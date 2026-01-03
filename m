From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lamb: init at unstable-2025-12-22
Date: Sat, 03 Jan 2026 15:23:09 +0000
Message-ID: <476625.patch.c3c9d68a45bf@nixpkgs.nixlore.dev>
In-Reply-To: <476625@nixpkgs.nixlore.dev>
References: <476625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476625/commits/c3c9d68a45bf49934623589533a3f6a2c35174a3
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lamb/package.nix | 75 ++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/la/lamb/package.nix

diff --git a/pkgs/by-name/la/lamb/package.nix b/pkgs/by-name/la/lamb/package.nix
new file mode 100644
index 000000000000..2da378a2dd7c
--- /dev/null
+++ b/pkgs/by-name/la/lamb/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gnugrep,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lamb";
+  version = "unstable-2025-12-22";
+
+  src = fetchFromGitHub {
+    owner = "tsoding";
+    repo = "lamb";
+    rev = "50938686d4b8ae929121b62a67243baf72867cde";
+    hash = "sha256-ALqjh4DmvysdcGQQrCW87r5rvmCrEWPcViN4zg026nY=";
+  };
+
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+
+  buildPhase = ''
+    runHook preBuild
+    ${stdenv.cc.targetPrefix}cc -o lamb lamb.c
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 lamb -t "$out/bin"
+    install -Dm644 std.lamb -t "$out/share/lamb"
+
+    runHook postInstall
+  '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  nativeCheckInputs = [
+    gnugrep
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    output="$(
+      {
+        printf '%s\n' \
+          'pair 69 (pair 420 1337)' \
+          'xs = pair 69 (pair 420 1337)' \
+          'first xs' \
+          'second xs' \
+          'first (second xs)' \
+          ':q'
+      } | ./lamb ./std.lamb 2>&1
+    )"
+
+    grep -Fq "RESULT: 69" <<<"$output"
+    grep -Fq "RESULT: 420" <<<"$output"
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Tiny pure functional programming language in C";
+    homepage = "https://github.com/tsoding/lamb";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "lamb";
+    platforms = lib.platforms.unix;
+  };
+})
