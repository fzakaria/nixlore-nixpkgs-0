From: "Nettika" <nettika@leaf.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-whereis: init at 1.2.3
Date: Tue, 10 Feb 2026 05:17:19 +0000
Message-ID: <488955.patch.d839a25962d6@nixpkgs.nixlore.dev>
In-Reply-To: <488955@nixpkgs.nixlore.dev>
References: <488955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488955/commits/d839a25962d606971ace6375fe2c720416fae118
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixpkgs-whereis/package.nix | 59 +++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixpkgs-whereis/package.nix

diff --git a/pkgs/by-name/ni/nixpkgs-whereis/package.nix b/pkgs/by-name/ni/nixpkgs-whereis/package.nix
new file mode 100644
index 000000000000..a8ee3698642e
--- /dev/null
+++ b/pkgs/by-name/ni/nixpkgs-whereis/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  makeWrapper,
+  coreutils,
+  fish,
+  jq,
+  nix,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixpkgs-whereis";
+  version = "1.2.3";
+
+  src = fetchgit {
+    url = "https://git.envs.net/binarycat/nixpkgs-whereis.git";
+    rev = finalAttrs.version;
+    hash = "sha256-CZokiob077hNf/ipKWQL1bo+8dXoLcpT748xFoQRMbI=";
+  };
+
+  nativeBuildInputs = [
+    fish
+    makeWrapper
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    patchShebangs $out/bin/nixpkgs-whereis
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/nixpkgs-whereis \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          fish
+          jq
+          nix
+        ]
+      }
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "nixpkgs-whereis --version";
+  };
+
+  meta = {
+    description = "Simple command to check where in nixpkgs an attribute is defined";
+    homepage = "https://git.envs.net/binarycat/nixpkgs-whereis";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ nettika ];
+    mainProgram = "nixpkgs-whereis";
+    platforms = lib.platforms.unix;
+  };
+})
