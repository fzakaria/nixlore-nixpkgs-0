From: "archandanime" <36922812+archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-install: validate options requiring arguments
Date: Sat, 17 Oct 2026 12:34:38 +0000
Message-ID: <575232.patch.0461a7822b1c@nixpkgs.nixlore.dev>
In-Reply-To: <575232@nixpkgs.nixlore.dev>
References: <575232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575232/commits/0461a7822b1c90b662a23b58c15ad3a37ee19771
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several options taking arguments (--root, --channel, --flake,
--system, and --max-jobs) executed shift 1 without verifying that an
argument was supplied.

When invoked with a trailing flag without a value (e.g.
`nixos-install --root`), shift fails on an empty parameter list,
causing bash to silently abort under set -e.

Use log to output a clear error message and exit 1 when an argument
is missing, matching the existing behavior of --file and --attr.
---
 .../by-name/ni/nixos-install/nixos-install.sh | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index d0bf5c5084e0..a7e86fd0db4b 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -30,6 +30,10 @@ while [ "$#" -gt 0 ]; do
     i="$1"; shift 1
     case "$i" in
         --max-jobs|-j|--cores|-I|--substituters|--log-format)
+            if [ -z "$1" ]; then
+                log "$0: '$i' requires an argument"
+                exit 1
+            fi
             j="$1"; shift 1
             extraBuildFlags+=("$i" "$j")
             ;;
@@ -39,13 +43,25 @@ while [ "$#" -gt 0 ]; do
             extraBuildFlags+=("$i" "$j" "$k")
             ;;
         --root)
+            if [ -z "$1" ]; then
+                log "$0: '$i' requires an argument"
+                exit 1
+            fi
             mountPoint="$1"; shift 1
             ;;
         --system|--closure|--store-path)
+            if [ -z "$1" ]; then
+                log "$0: '$i' requires an argument"
+                exit 1
+            fi
             system="$1"; shift 1
             requestedBuildMethods["system"]=1
             ;;
         --flake)
+            if [ -z "$1" ]; then
+                log "$0: '$i' requires an argument"
+                exit 1
+            fi
           flake="$1"
           flakeFlags=(--extra-experimental-features 'nix-command flakes')
           requestedBuildMethods["flake"]=1
@@ -88,6 +104,10 @@ while [ "$#" -gt 0 ]; do
           lockFlags+=("$i" "$j" "$k")
           ;;
         --channel)
+            if [ -z "$1" ]; then
+                log "$0: '$i' requires an argument"
+                exit 1
+            fi
             channelPath="$1"; shift 1
             ;;
         --no-channel-copy)
