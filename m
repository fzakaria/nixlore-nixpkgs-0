From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge: fix build with GCC 15
Date: Thu, 01 Jan 2026 21:31:29 +0000
Message-ID: <476038.patch.80aa94dad8b0@nixpkgs.nixlore.dev>
In-Reply-To: <476038@nixpkgs.nixlore.dev>
References: <476038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476038/commits/80aa94dad8b065f486d5e3c58935fb037e427e2f
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/surge/package.nix b/pkgs/by-name/su/surge/package.nix
index 48a28452d0b8..6d8734803635 100644
--- a/pkgs/by-name/su/surge/package.nix
+++ b/pkgs/by-name/su/surge/package.nix
@@ -70,6 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
     rsync
   ];
 
+  # Fix build with gcc 15
+  env.NIX_CFLAGS_COMPILE = "-Wno-deprecated";
+
   postPatch = ''
     substituteInPlace src/common/SurgeStorage.cpp \
       --replace "/usr/share/Surge" "$out/share/surge"
