From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncps: workaround older Go version in the master branch
Date: Sat, 27 Dec 2025 08:35:46 +0000
Message-ID: <474517.patch.4ea7a7dc5074@nixpkgs.nixlore.dev>
In-Reply-To: <474517@nixpkgs.nixlore.dev>
References: <474517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474517/commits/4ea7a7dc507483f76dd8af1bc73f06c74e4c1206
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ncps is built with Go 1.25.5 that is available in release-25.11 but
master is currently still using 1.25.4 (update waiting in the
staging/staging-next branches.) This is a workaround for this issue and will
automatically becomes no-op once Go is updated.
---
 pkgs/by-name/nc/ncps/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index e97fd113eab7..fc0a5886c30c 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -3,6 +3,7 @@
   curl,
   dbmate,
   fetchFromGitHub,
+  go,
   lib,
   minio,
   minio-client,
@@ -25,6 +26,14 @@ let
       "-X github.com/kalbasit/ncps/cmd.Version=v${finalAttrs.version}"
     ];
 
+    # XXX: ncps is built with Go 1.25.5 that is available in release-25.11 but
+    # master is currently still using 1.25.4 (update waiting in the
+    # staging/staging-next branches.) This is a workaround for this issue and
+    # will automatically becomes no-op once Go is updated.
+    preBuild = lib.optionalString (go.version == "1.25.4") ''
+      sed -e 's:go 1.25.5:go 1.25.4:g' -i go.mod
+    '';
+
     vendorHash = "sha256-3YPKlz7+x7nYCqKmOroaiUyZGKIQMGFxcNyPnrA9Tio=";
 
     doCheck = true;
