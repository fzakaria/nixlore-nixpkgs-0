From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system-path: remove more wrappers
Date: Wed, 07 Jan 2026 10:44:51 +0000
Message-ID: <477696.patch.7d2c68dd9a52@nixpkgs.nixlore.dev>
In-Reply-To: <477696@nixpkgs.nixlore.dev>
References: <477696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477696/commits/7d2c68dd9a526b9d9465cc5c879051e7cf9eb019
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/system-path.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index b9d58685f52a..c014f00da605 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -214,6 +214,7 @@ in
       postBuild = ''
         # Remove wrapped binaries, they shouldn't be accessible via PATH.
         find $out/bin -maxdepth 1 -name ".*-wrapped" -type l -delete
+        find $out/bin -maxdepth 1 -name ".*-wrapped_*" -type l -delete
 
         if [ -x $out/bin/glib-compile-schemas -a -w $out/share/glib-2.0/schemas ]; then
             $out/bin/glib-compile-schemas $out/share/glib-2.0/schemas
