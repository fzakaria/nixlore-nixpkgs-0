From: "Adam Beer" <awebeer256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xdg: remove trailing slash from basedir default values
Date: Tue, 08 Dec 2026 20:00:57 +0000
Message-ID: <599555.patch.08ffde94b033@nixpkgs.nixlore.dev>
In-Reply-To: <599555@nixpkgs.nixlore.dev>
References: <599555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599555/commits/08ffde94b0333f7a80fee809254767e989593331
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specification at https://specifications.freedesktop.org/basedir/latest/
does not directly discuss the question of trailing slashes, but all of the
default values specified there, except the one for XDG_DATA_DIRS, are presented
without trailing slashes.

(cherry picked from commit fed390b8ca9b4f7281d99ddab525915703cbd31a)
---
 nixos/modules/config/xdg/directories.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/xdg/directories.nix b/nixos/modules/config/xdg/directories.nix
index d264d6843778..838d9b8a3d40 100644
--- a/nixos/modules/config/xdg/directories.nix
+++ b/nixos/modules/config/xdg/directories.nix
@@ -11,7 +11,7 @@
           name: default:
           lib.mkOption {
             type = lib.types.str;
-            default = "$HOME/${default}/";
+            default = "$HOME/${default}";
             description = "Value of `$XDG_${name}_HOME` environment variable";
           };
       in
