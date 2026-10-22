From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aggregateModules: Restrict pathsToLink
Date: Thu, 22 Oct 2026 07:56:06 +0000
Message-ID: <577219.patch.4c2edecc43ff@nixpkgs.nixlore.dev>
In-Reply-To: <577219@nixpkgs.nixlore.dev>
References: <577219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577219/commits/4c2edecc43ffdb7b8d1ae80a2872e436fdd34b67
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not *entirely* clear if `depmod.d` is actually something we want
here, but it has always been possible for module packages to add files
to this, and conceptually it makes at least *some* sense, so let's leave
it.
---
 pkgs/os-specific/linux/kmod/aggregator.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index ad7d3b330b7d..c32e4177e581 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -11,6 +11,11 @@ buildEnv {
 
   paths = modules;
 
+  pathsToLink = [
+    "/lib/modules"
+    "/etc/depmod.d"
+  ];
+
   postBuild = ''
     source ${stdenvNoCC}/setup
 
