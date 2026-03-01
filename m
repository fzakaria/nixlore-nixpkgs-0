From: "NullString1" <kernd2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reredirect: 0.3 -> unstable-2026-02-15
Date: Sun, 01 Mar 2026 14:16:21 +0000
Message-ID: <495525.patch.4bcf914d0f5e@nixpkgs.nixlore.dev>
In-Reply-To: <495525@nixpkgs.nixlore.dev>
References: <495525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495525/commits/4bcf914d0f5ee20c7b768f7f9f4ba5eb283762af
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reredirect/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/reredirect/package.nix b/pkgs/by-name/re/reredirect/package.nix
index 90bb734e7a90..fa8d52b9c237 100644
--- a/pkgs/by-name/re/reredirect/package.nix
+++ b/pkgs/by-name/re/reredirect/package.nix
@@ -6,20 +6,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reredirect";
-  version = "0.3";
+  version = "unstable-2026-02-15";
 
   src = fetchFromGitHub {
     owner = "jerome-pouiller";
     repo = "reredirect";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-RHRamDo7afnJ4DlOVAqM8lQAC60YESGSMKa8Io2vcX0=";
+    rev = "b85df395e18d09b54e1fb73dfe344f8f04224a83";
+    sha256 = "sha256-lLhF8taK6PqWo4u6pMZDN2PZavnWwsz4NbEUT7EtULo=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   postFixup = ''
     substituteInPlace ${placeholder "out"}/bin/relink \
-      --replace "reredirect" "${placeholder "out"}/bin/reredirect"
+      --replace-fail "reredirect" "${placeholder "out"}/bin/reredirect"
   '';
 
   meta = {
