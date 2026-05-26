From: "Jakob Stender Guldberg" <jakob1379@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tana: enable PipeWire audio capture
Date: Tue, 26 May 2026 19:08:01 +0000
Message-ID: <524548.patch.a438f36b61d0@nixpkgs.nixlore.dev>
In-Reply-To: <524548@nixpkgs.nixlore.dev>
References: <524548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524548/commits/a438f36b61d0f4a0b5ab074bad8cd25b3bd70041
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tana/package.nix              | 34 +++++++++++++
 .../ta/tana/pipewire-system-audio.patch       | 50 +++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ta/tana/pipewire-system-audio.patch

diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index be2bf57223d9..ab7d1ed8b44d 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -24,6 +24,8 @@
   nspr,
   nss,
   pango,
+  pipewire,
+  replaceVars,
   systemd,
   fetchurl,
   autoPatchelfHook,
@@ -87,6 +89,38 @@ stdenv.mkDerivation {
     systemd
   ];
 
+  patches = [
+    (replaceVars ./pipewire-system-audio.patch {
+      pipewire = lib.getBin pipewire;
+    })
+  ];
+
+  postPatch = ''
+    main="usr/lib/tana/resources/app/build/main.js"
+
+    unsupportedBranch='else Ox=()=>(console.warn("System audio capture not supported on this platform"),"denied"),Dx=async()=>(console.warn("System audio capture not supported on this platform"),"denied"),Nx=async()=>{throw console.warn("System audio capture not supported on this platform"),new Error("System audio capture not supported on this platform")};var HM=require("electron")'
+    pipewireBranch='else { let systemAudio = require("./nix-pipewire-system-audio.js"); Ox = systemAudio.getSystemAudioPermission; Dx = systemAudio.requestSystemAudioPermission; Nx = systemAudio.recordSystemAudio; } var HM=require("electron")'
+
+    # Tana ships minified Electron code. Keep these checks strict so version
+    # bumps fail loudly if upstream changes the audio capture implementation.
+    grep -Fq -- "$unsupportedBranch" "$main" || {
+      echo "Tana system-audio patch target not found" >&2
+      exit 1
+    }
+
+    substituteInPlace "$main" \
+      --replace-fail "$unsupportedBranch" "$pipewireBranch"
+
+    loopbackCount="$(grep -oF 'audio:"loopback"' "$main" | wc -l | tr -d ' ')"
+    if [ "$loopbackCount" -ne 2 ]; then
+      echo "Expected 2 Tana loopback targets, found $loopbackCount" >&2
+      exit 1
+    fi
+
+    substituteInPlace "$main" \
+      --replace-fail 'audio:"loopback"' 'audio:n.frame'
+  '';
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out
diff --git a/pkgs/by-name/ta/tana/pipewire-system-audio.patch b/pkgs/by-name/ta/tana/pipewire-system-audio.patch
new file mode 100644
index 000000000000..51ade953e0f5
--- /dev/null
+++ b/pkgs/by-name/ta/tana/pipewire-system-audio.patch
@@ -0,0 +1,50 @@
+diff --git a/usr/lib/tana/resources/app/build/nix-pipewire-system-audio.js b/usr/lib/tana/resources/app/build/nix-pipewire-system-audio.js
+new file mode 100644
+index 0000000..ef4e521
+--- /dev/null
++++ b/usr/lib/tana/resources/app/build/nix-pipewire-system-audio.js
+@@ -0,0 +1,41 @@
++const childProcess = require("child_process");
++const stream = require("stream");
++
++function getSystemAudioPermission() {
++  return "authorized";
++}
++
++async function requestSystemAudioPermission() {
++  return "authorized";
++}
++
++async function recordSystemAudio() {
++  const output = new stream.PassThrough();
++  const recorder = childProcess.spawn(
++    "@pipewire@/bin/pw-record",
++    ["--raw", "--format", "f32", "--rate", "48000", "--channels", "2", "-"],
++    { stdio: ["ignore", "pipe", "pipe"] }
++  );
++
++  recorder.stdout.pipe(output);
++  recorder.stderr.on("data", data =>
++    console.warn("pw-record:", data.toString().trim())
++  );
++  recorder.on("error", error => output.emit("error", error));
++  recorder.on("close", (code, signal) => {
++    if (code && code !== 0) {
++      output.emit(
++        "error",
++        new Error("pw-record exited " + code + (signal ? " signal " + signal : ""))
++      );
++    } else {
++      output.end();
++    }
++  });
++  output.on("close", () => {
++    if (!recorder.killed) recorder.kill("SIGTERM");
++  });
++
++  return output;
++}
++
++exports.getSystemAudioPermission = getSystemAudioPermission;
++exports.requestSystemAudioPermission = requestSystemAudioPermission;
++exports.recordSystemAudio = recordSystemAudio;
