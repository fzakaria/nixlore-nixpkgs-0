From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f3: 9.0 -> 10.0
Date: Fri, 01 May 2026 23:32:00 +0000
Message-ID: <515661.patch.ed4d1fc34d74@nixpkgs.nixlore.dev>
In-Reply-To: <515661@nixpkgs.nixlore.dev>
References: <515661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515661/commits/ed4d1fc34d74ccea48b46187a1e18c1148aee5e5
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/f3/f3/package.nix b/pkgs/by-name/f3/f3/package.nix
index 9143b484cb8f..653036e6f28c 100644
--- a/pkgs/by-name/f3/f3/package.nix
+++ b/pkgs/by-name/f3/f3/package.nix
@@ -9,19 +9,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "f3";
-  version = "9.0";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "AltraMayor";
     repo = "f3";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ZajlFGXJcYUVe/wUFfdPYVW8stOo1Aqe8uD2Bm9KIk0=";
+    sha256 = "sha256-AyNk6qjPIu/Dodq9NLVgVQdslDnoeY7htqvXZCnj3a8=";
   };
 
   postPatch = ''
     sed -i 's/-oroot -groot//' Makefile
 
-    for f in f3write.h2w log-f3wr; do
+    for f in scripts/{f3write.h2w,log-f3wr}; do
      substituteInPlace $f \
        --replace '$(dirname $0)' $out/bin
     done
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isLinux "install-extra";
 
   postInstall = ''
-    install -Dm555 -t $out/bin f3write.h2w log-f3wr
+    install -Dm555 -t $out/bin scripts/{f3write.h2w,log-f3wr}
     install -Dm444 -t $out/share/doc/f3 LICENSE README.rst
   '';
 
