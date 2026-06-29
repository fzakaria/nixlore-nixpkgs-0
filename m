From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xandikos: install manpages
Date: Mon, 29 Jun 2026 17:42:41 +0000
Message-ID: <536741.patch.af2d1b47d387@nixpkgs.nixlore.dev>
In-Reply-To: <536741@nixpkgs.nixlore.dev>
References: <536741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536741/commits/af2d1b47d387b04d1eccd8109afd9c9c6cf80498
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xandikos/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/xa/xandikos/package.nix b/pkgs/by-name/xa/xandikos/package.nix
index d323f80d70a7..58b217a4d34a 100644
--- a/pkgs/by-name/xa/xandikos/package.nix
+++ b/pkgs/by-name/xa/xandikos/package.nix
@@ -3,6 +3,7 @@
   lib,
   nixosTests,
   python3Packages,
+  installShellFiles,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -33,6 +34,12 @@ python3Packages.buildPythonApplication rec {
     vobject
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage man/xandikos{,-milter}.8
+  '';
+
   passthru.tests.xandikos = nixosTests.xandikos;
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
