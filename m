From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gpgmepp: remove -unknown suffix from pkgconfig version
Date: Mon, 29 Dec 2025 13:50:38 +0000
Message-ID: <475048.patch.382f3ab3e24d@nixpkgs.nixlore.dev>
In-Reply-To: <475048@nixpkgs.nixlore.dev>
References: <475048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475048/commits/382f3ab3e24dc3084cac9cb6144a68c61e19ded5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpgmepp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gp/gpgmepp/package.nix b/pkgs/by-name/gp/gpgmepp/package.nix
index 1c8225759bd1..ff8477098a01 100644
--- a/pkgs/by-name/gp/gpgmepp/package.nix
+++ b/pkgs/by-name/gp/gpgmepp/package.nix
@@ -16,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1HlgScBnCKJvMJb3SO8JU0fho8HlcFYXAf6VLD9WU4I=";
   };
 
+  postPatch = ''
+    # remove -unknown suffix from pkgconfig version
+    substituteInPlace cmake/modules/G10GetFullVersion.cmake \
+      --replace-fail '"''${version}-unknown"' '"''${version}"'
+  '';
+
   outputs = [
     "out"
     "dev"
