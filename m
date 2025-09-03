From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] timeshift: use `util-linuxMinimal`
Date: Wed, 03 Sep 2025 13:38:28 +0000
Message-ID: <439857.patch.ea9c6a41441e@nixpkgs.nixlore.dev>
In-Reply-To: <439857@nixpkgs.nixlore.dev>
References: <439857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439857/commits/ea9c6a41441e82e671afe771450e9dfbfc21fdd9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/timeshift/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
index 8a2902d8ca9d..258b49c22225 100644
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ b/pkgs/applications/backup/timeshift/unwrapped.nix
@@ -11,7 +11,7 @@
   gtk3,
   json-glib,
   libgee,
-  util-linux,
+  util-linuxMinimal,
   vte,
   xapp,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     for FILE in src/Core/Main.vala src/Utility/Device.vala; do
       substituteInPlace "$FILE" \
-        --replace-fail "/sbin/blkid" "${lib.getExe' util-linux "blkid"}"
+        --replace-fail "/sbin/blkid" "${lib.getExe' util-linuxMinimal "blkid"}"
     done
 
     substituteInPlace ./src/Utility/IconManager.vala \
