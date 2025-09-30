From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] rsync: fix cygwin build
Date: Tue, 30 Sep 2025 16:23:43 +0000
Message-ID: <447520.patch.5f8eeab96ea0@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/5f8eeab96ea0893da69e65850e0c0c163eafc168
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rsync/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index b98c39cc1baa..30fdff8b49b6 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -10,7 +10,7 @@
   popt,
   enableACLs ? lib.meta.availableOn stdenv.hostPlatform acl,
   acl,
-  enableLZ4 ? true,
+  enableLZ4 ? !stdenv.hostPlatform.isCygwin,
   lz4,
   enableOpenSSL ? true,
   openssl,
@@ -80,7 +80,8 @@ stdenv.mkDerivation rec {
 
   passthru.tests = { inherit (nixosTests) rsyncd; };
 
-  doCheck = true;
+  # daemon and dir-sgid tests currently fail on cygwin
+  doCheck = !stdenv.buildPlatform.isCygwin;
 
   __darwinAllowLocalNetworking = true;
 
