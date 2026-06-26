From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] incus: 7.1.0 -> 7.2.0
Date: Fri, 26 Jun 2026 17:03:34 +0000
Message-ID: <535740.patch.c4363c36c5c2@nixpkgs.nixlore.dev>
In-Reply-To: <535740@nixpkgs.nixlore.dev>
References: <535740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535740/commits/c4363c36c5c28878d3c741f640332c5d4c805bd4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lxc/incus/releases/tag/v7.2.0

Advisories:
- https://github.com/lxc/incus/security/advisories/GHSA-48q5-w887-33wv (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-73hr-m85f-64v9 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-vxp5-584q-c479 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-2q3f-q5pq-g8wv (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-v6mj-8pf4-hhw4 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-f6m5-xw2g-xc4x (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-c9f5-j9c3-mhrg (High)
- https://github.com/lxc/incus/security/advisories/GHSA-64f3-v33m-w89f (High)

(cherry picked from commit 387d5d25f4210a01ef9e51a4cfa6bae4ebf96405)
---
 pkgs/by-name/in/incus/generic.nix |  1 +
 pkgs/by-name/in/incus/package.nix | 14 ++++----------
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
index d65be430f557..827280a10bab 100644
--- a/pkgs/by-name/in/incus/generic.nix
+++ b/pkgs/by-name/in/incus/generic.nix
@@ -121,6 +121,7 @@ buildGoModule (finalAttrs: {
   '';
 
   postBuild = ''
+    export HOME=$(mktemp -d)
     # build docs
     mkdir -p .sphinx/deps
     ln -s ${buildPackages.python3.pkgs.swagger-ui-bundle.src} .sphinx/deps/swagger-ui
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index 8ffc9f825563..8493e9b65d56 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -1,14 +1,8 @@
 import ./generic.nix {
-  hash = "sha256-g0YnvPMwk7WpYCl5VbRtHKVYoLlrk6QYhRaRRqulVQM=";
-  version = "7.1.0";
-  vendorHash = "sha256-VqvDrjdBTblqEOY/HtoKXGRAdoTJpSWxkmgJNNPw6eQ=";
-  patches = fetchpatch2: [
-    (fetchpatch2 {
-      name = "lxc-fix-environment-quoting.patch";
-      url = "https://github.com/lxc/incus/commit/a1276cdb57297245496ac8c1db76b90d1fcebd3b.patch?full_index=1";
-      hash = "sha256-NqEMYcDYx18KbqShKxmaK1o08c8/X4O87zXclQ36Ors=";
-    })
-  ];
+  hash = "sha256-GVCC0nV5Ghd9BroVC4ysqiTIQ3AtXIJ+EG6VbJVQBB4=";
+  version = "7.2.0";
+  vendorHash = "sha256-0lBMQXQEf+oYlvyoFV2VTpJbY+reavCJZQkzt9UbnaI=";
+  patches = fetchpatch2: [ ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];
