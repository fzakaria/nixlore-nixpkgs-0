From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garage: enable journald feature
Date: Fri, 10 Oct 2025 16:58:25 +0000
Message-ID: <450736.patch.1afe6d8fbdc2@nixpkgs.nixlore.dev>
In-Reply-To: <450736@nixpkgs.nixlore.dev>
References: <450736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450736/commits/1afe6d8fbdc2029dd582d3cd807825bf5ef144c6
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: 25.11 already has the feature enabled, but 25.05 needs additonal version guarding.
---
 pkgs/tools/filesystems/garage/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 32cf2cbb31f7..ee703826397c 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -61,6 +61,7 @@ let
         "bundled-libs"
       ]
       ++ lib.optional (lib.versionOlder version "1.0") "sled"
+      ++ lib.optional (lib.versionAtLeast version "1.2") "journald"
       ++ [
         "metrics"
         "k2v"
@@ -79,6 +80,7 @@ let
         "bundled-libs"
       ]
       ++ lib.optional (lib.versionOlder version "1.0") "sled"
+      ++ lib.optional (lib.versionAtLeast version "1.2") "journald"
       ++ [
         "lmdb"
         "sqlite"
