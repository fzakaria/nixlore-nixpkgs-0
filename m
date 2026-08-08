From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] processmonitor: init at 1.5.0
Date: Sat, 08 Aug 2026 04:19:57 +0000
Message-ID: <550383.patch.9f7dcdb24a06@nixpkgs.nixlore.dev>
In-Reply-To: <550383@nixpkgs.nixlore.dev>
References: <550383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550383/commits/9f7dcdb24a06f944d2baa932b9f559783b37a241
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/processmonitor/package.nix | 93 ++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/pr/processmonitor/package.nix

diff --git a/pkgs/by-name/pr/processmonitor/package.nix b/pkgs/by-name/pr/processmonitor/package.nix
new file mode 100644
index 000000000000..bf5985a4dd35
--- /dev/null
+++ b/pkgs/by-name/pr/processmonitor/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  makeWrapper,
+  writeShellApplication,
+  testers,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "processmonitor";
+  version = "1.5.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchzip {
+    url = "https://bitbucket.org/objective-see/deploy/downloads/ProcessMonitor_${finalAttrs.version}.zip";
+    hash = "sha256-FQvQ80YVH6kSkAKKLWVaNdLCB5CqIBqG0vkD97KVEcs=";
+
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R ProcessMonitor.app $out/Applications/
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper $out/Applications/ProcessMonitor.app/Contents/MacOS/ProcessMonitor $out/bin/processmonitor
+  '';
+
+  passthru = {
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-processmonitor";
+      text = ''
+        latest_version=$(curl -s https://objective-see.org/products/changelogs/ProcessMonitor.txt | grep -m1 -oE '[0-9]+\.[0-9]+\.[0-9]+')
+        update-source-version processmonitor "$latest_version"
+      '';
+    });
+
+    tests = {
+      help = testers.runCommand {
+        name = "processmonitor-help-test";
+        buildInputs = [ finalAttrs.finalPackage ];
+        script = ''
+          # Capture both stdout and stderr, and use `|| true` to suppress the 255 exit code
+          # which occurs because of the wrong help exit code imlementation in processmonitor
+          # Fix when this is merged: https://github.com/objective-see/ProcessMonitor/pull/11
+          output=$(processmonitor -h 2>&1 || true)
+
+          echo "$output" | grep -F "ProcessMonitor (v${finalAttrs.version})"
+
+          touch $out
+        '';
+      };
+    };
+  };
+
+  meta = {
+    mainProgram = "processmonitor";
+    description = "Advanced utility that monitors process creations and terminations on macOS";
+    longDescription = ''
+      ProcessMonitor leverages Apple's Endpoint Security Framework to capture system-wide process events.
+    '';
+    homepage = "https://objective-see.org/products/utilities.html#ProcessMonitor";
+    downloadPage = "https://objective-see.org/products/utilities.html#ProcessMonitor";
+    changelog = "https://objective-see.org/products/changelogs/ProcessMonitor.txt";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    identifiers = {
+      cpeParts = {
+        vendor = "objective-see";
+        product = "processmonitor";
+        version = finalAttrs.version;
+        target_sw = "macos";
+      };
+      purlParts = {
+        type = "generic";
+        spec = "objective-see/processmonitor@${finalAttrs.version}?download_url=https://bitbucket.org/objective-see/deploy/downloads/ProcessMonitor_${finalAttrs.version}.zip";
+      };
+    };
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
