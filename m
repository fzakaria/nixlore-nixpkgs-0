From: "warp" <rfilicev6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s-ecosystem: init at 1.0.0
Date: Fri, 21 Aug 2026 11:24:13 +0000
Message-ID: <555026.patch.064c2e6dfeaf@nixpkgs.nixlore.dev>
In-Reply-To: <555026@nixpkgs.nixlore.dev>
References: <555026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555026/commits/064c2e6dfeaf3b249176607cb71fcf3a483d56b8
X-GitHub-Login: hubbydenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s-/s-ecosystem/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/s-/s-ecosystem/package.nix

diff --git a/pkgs/by-name/s-/s-ecosystem/package.nix b/pkgs/by-name/s-/s-ecosystem/package.nix
new file mode 100644
index 000000000000..2135c7ae4d91
--- /dev/null
+++ b/pkgs/by-name/s-/s-ecosystem/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "s-ecosystem";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "hubbydenny";
+    repo = "S-ecosystem";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail "g++" "${stdenv.cc}/bin/g++"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -Dm755 sfetch $out/bin/sfetch
+    install -Dm755 scat $out/bin/scat
+    install -Dm755 sls $out/bin/sls
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Shell utilities: sfetch, scat, sls";
+    homepage = "https://github.com/hubbydenny/S-ecosystem";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "sfetch";
+    maintainers = [ ];
+  };
+});
