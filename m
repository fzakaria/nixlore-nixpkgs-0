From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/45] libnest2d: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:36:59 +0000
Message-ID: <492165.patch.b8a14a5e7adf@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/b8a14a5e7adf1c21295d69f417413c01afdc3a9a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnest2d/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnest2d/package.nix b/pkgs/by-name/li/libnest2d/package.nix
index eec7acc9f86c..a43427264c93 100644
--- a/pkgs/by-name/li/libnest2d/package.nix
+++ b/pkgs/by-name/li/libnest2d/package.nix
@@ -37,7 +37,8 @@ stdenv.mkDerivation {
   ];
   nativeBuildInputs = [ cmake ];
 
-  CLIPPER_PATH = "${clipper.out}";
+  env.CLIPPER_PATH = clipper.out;
+
   cmakeFlags = [ "-DLIBNEST2D_HEADER_ONLY=OFF" ];
 
   meta = {
