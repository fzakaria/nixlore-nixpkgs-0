From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lib/make-multi-disk-zfs-image: use structuredAttrs instead of passAsFile
Date: Sat, 02 May 2026 10:58:38 +0000
Message-ID: <515828.patch.90a2d70abe2d@nixpkgs.nixlore.dev>
In-Reply-To: <515828@nixpkgs.nixlore.dev>
References: <515828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515828/commits/90a2d70abe2d07121f9f95bc2a93163423e3fe89
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-multi-disk-zfs-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
index 69d05ab004f6..dd49009450a0 100644
--- a/nixos/lib/make-multi-disk-zfs-image.nix
+++ b/nixos/lib/make-multi-disk-zfs-image.nix
@@ -221,12 +221,12 @@ let
             };
           }) mountable;
         };
-        passAsFile = [ "filesystems" ];
+        __structuredAttrs = true;
       }
       ''
         (
           echo "builtins.fromJSON '''"
-          jq . < "$filesystemsPath"
+          printf "%s" "$filesystems" | jq .
           echo "'''"
         ) > $out
 
