From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus: fix lxc environment quoting
Date: Mon, 01 Jun 2026 14:57:48 +0000
Message-ID: <526740.patch.ca8c65b7d44c@nixpkgs.nixlore.dev>
In-Reply-To: <526740@nixpkgs.nixlore.dev>
References: <526740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526740/commits/ca8c65b7d44c2eb02d66ef6d7c028c35db1428d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lxc/incus/pull/3432/changes/a1276cdb57297245496ac8c1db76b90d1fcebd3b
https://discuss.linuxcontainers.org/t/new-incus-install-fails-to-start-container/26742/12
(cherry picked from commit ded934aa3a5b55f643b45b1d1f5bacd10ac7a4c4)
---
 pkgs/by-name/in/incus/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index d646004f03af..8ffc9f825563 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -2,7 +2,13 @@ import ./generic.nix {
   hash = "sha256-g0YnvPMwk7WpYCl5VbRtHKVYoLlrk6QYhRaRRqulVQM=";
   version = "7.1.0";
   vendorHash = "sha256-VqvDrjdBTblqEOY/HtoKXGRAdoTJpSWxkmgJNNPw6eQ=";
-  patches = [ ];
+  patches = fetchpatch2: [
+    (fetchpatch2 {
+      name = "lxc-fix-environment-quoting.patch";
+      url = "https://github.com/lxc/incus/commit/a1276cdb57297245496ac8c1db76b90d1fcebd3b.patch?full_index=1";
+      hash = "sha256-NqEMYcDYx18KbqShKxmaK1o08c8/X4O87zXclQ36Ors=";
+    })
+  ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"
   ];
