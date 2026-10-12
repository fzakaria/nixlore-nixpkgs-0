From: "archandanime" <36922812+archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-enter: validate options requiring arguments
Date: Mon, 12 Oct 2026 06:22:28 +0000
Message-ID: <573077.patch.31308f18bbd8@nixpkgs.nixlore.dev>
In-Reply-To: <573077@nixpkgs.nixlore.dev>
References: <573077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573077/commits/31308f18bbd8e121b3b23ad11f3a7a2a9c1fd00b
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Options requiring arguments (--root, --system, and --command/-c)
executed shift 1 without checking if a value was provided.

When invoked with a trailing flag (e.g. `nixos-enter --root`), shift fails
on the empty parameter list, causing bash to exit with a raw shell
error under set -e:

  nixos-enter: line 26: shift: shift count must be <= $#

Check that $1 is non-empty before shifting to produce a clear error.
---
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
index c57a7858110a..da56297701a8 100755
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -26,9 +26,17 @@ while [ "$#" -gt 0 ]; do
     i="$1"; shift 1
     case "$i" in
         --root)
+            if [ -z "$1" ]; then
+                echo "$0: '$i' requires an argument" >&2
+                exit 1
+            fi
             mountPoint="$1"; shift 1
             ;;
         --system)
+            if [ -z "$1" ]; then
+                echo "$0: '$i' requires an argument" >&2
+                exit 1
+            fi
             system="$1"; shift 1
             ;;
         --help)
@@ -36,6 +44,10 @@ while [ "$#" -gt 0 ]; do
             exit 1
             ;;
         --command|-c)
+            if [ -z "$1" ]; then
+                echo "$0: '$i' requires an argument" >&2
+                exit 1
+            fi
             command=("$system/sw/bin/bash" "-c" "$1")
             shift 1
             ;;
