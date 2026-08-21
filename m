From: "warp" <rfilicev6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add s-ecosystem 1.0.0
Date: Fri, 21 Aug 2026 11:06:53 +0000
Message-ID: <555022.patch.0954d14447ac@nixpkgs.nixlore.dev>
In-Reply-To: <555022@nixpkgs.nixlore.dev>
References: <555022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555022/commits/0954d14447ac36df8ad1789d0264418c9d90c87b
X-GitHub-Login: hubbydenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s-/s-ecosystem/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/s-/s-ecosystem/package.nix

diff --git a/pkgs/by-name/s-/s-ecosystem/package.nix b/pkgs/by-name/s-/s-ecosystem/package.nix
new file mode 100644
index 000000000000..df78ddb7fcbe
--- /dev/null
+++ b/pkgs/by-name/s-/s-ecosystem/package.nix
@@ -0,0 +1,40 @@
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
+  postPatch = 
+    substituteInPlace Makefile --replace-fail "g++" "${stdenv.cc}/bin/g++"
+  ;
+
+  installPhase = 
+    runHook preInstall
+    mkdir -p $out/bin
+    install -Dm755 sfetch $out/bin/sfetch
+    install -Dm755 scat $out/bin/scat
+    install -Dm755 sls $out/bin/sls
+    runHook postInstall
+  ;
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
+
