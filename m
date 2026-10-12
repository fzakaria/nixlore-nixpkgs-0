From: "Ellyse Cedeno" <ellyse@ellyxir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] siddump-tool: init at 0-unstable-2024-02-23
Date: Mon, 12 Oct 2026 14:32:37 +0000
Message-ID: <573220.patch.465d4037fdb9@nixpkgs.nixlore.dev>
In-Reply-To: <573220@nixpkgs.nixlore.dev>
References: <573220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573220/commits/465d4037fdb931e26c7a661a34ed10c55c25372a
X-GitHub-Login: ellyxir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siddump-tool/package.nix | 70 ++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/si/siddump-tool/package.nix

diff --git a/pkgs/by-name/si/siddump-tool/package.nix b/pkgs/by-name/si/siddump-tool/package.nix
new file mode 100644
index 000000000000..0f08f0773d1a
--- /dev/null
+++ b/pkgs/by-name/si/siddump-tool/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "siddump-tool";
+  version = "0-unstable-2024-02-23";
+
+  src = fetchFromGitHub {
+    owner = "beachviking";
+    repo = "siddump-tool";
+    rev = "3a0d09594116dc43751f054a5b3982c2da33cebc";
+    hash = "sha256-sU30U4Q+eetI/92dbePWDZwBVbnpOdgHKsPkqG5ZlZA=";
+  };
+
+  # Upstream ships no build system, just two translation units.
+  buildPhase = ''
+    runHook preBuild
+
+    $CXX -O2 -o siddump cpu.cpp siddump.cpp
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 siddump $out/bin/siddump
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # siddump has no --version flag and exits 1 when it prints usage.
+    usage="$($out/bin/siddump 2>&1 || true)"
+    echo "$usage" | grep -q "Usage: SIDDUMP"
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "SID register dumper for C64 audio";
+    longDescription = ''
+      Adds functionality on top of the original SIDDump created by
+      Lasse Oorni and Stein Pedersen, including output modes (-m) for
+      writing the SID registers of every frame to a binary file or a
+      C include file.
+    '';
+    homepage = "https://github.com/beachviking/siddump-tool";
+    # Larsen's additions are MIT; the SIDDump core it builds on is BSD-3.
+    license = [
+      lib.licenses.mit
+      lib.licenses.bsd3
+    ];
+    mainProgram = "siddump";
+    maintainers = with lib.maintainers; [ ellyxir ];
+    platforms = lib.platforms.unix;
+  };
+})
