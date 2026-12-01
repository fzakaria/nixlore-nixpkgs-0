From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: implement `--extra-experimental-features` flag
Date: Tue, 01 Dec 2026 23:21:41 +0000
Message-ID: <596330.patch.9ee1ebf222d9@nixpkgs.nixlore.dev>
In-Reply-To: <596330@nixpkgs.nixlore.dev>
References: <596330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596330/commits/9ee1ebf222d9904d8b4d3c1469bfc57123bc381e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d01f8f465d9669e6628e5785fa2c76c86b84cf6c)
---
 pkgs/by-name/ni/nixos-option/nixos-option.8  | 6 ++++++
 pkgs/by-name/ni/nixos-option/nixos-option.sh | 5 +++++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.8 b/pkgs/by-name/ni/nixos-option/nixos-option.8
index 58d51c6a4c75..c1fe7b739f08 100644
--- a/pkgs/by-name/ni/nixos-option/nixos-option.8
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.8
@@ -15,6 +15,7 @@
 .br
 .Op Fl -no-flake
 .Op Fl -show-trace
+.Op Fl -extra-experimental-features Ar features
 .Ar option.name
 .
 .
@@ -76,6 +77,11 @@ if
 exists. With this option, it is possible to show options in non-flake NixOS
 configurations even if the current NixOS systems uses flakes.
 .
+.It Fl -extra-experimental-features
+Specify additional experimental feature flags to enable. This option is passed to the underlying
+.Xr nix-instantiate 1
+invocation.
+.
 .El
 .
 .
diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.sh b/pkgs/by-name/ni/nixos-option/nixos-option.sh
index d5d9b5b29f45..ec0422566df0 100644
--- a/pkgs/by-name/ni/nixos-option/nixos-option.sh
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.sh
@@ -69,6 +69,11 @@ while [[ $# -gt 0 ]]; do
       shift
       ;;
 
+    --extra-experimental-features)
+      nix_args+=("$1" "$2")
+      shift 2
+      ;;
+
     -*)
       echo >&2 "Unsupported option $1"
       exit 1
