From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk2: mark broken because it will be removed
Date: Thu, 23 Jul 2026 23:10:12 +0000
Message-ID: <545066.patch.f8e5095f9ba6@nixpkgs.nixlore.dev>
In-Reply-To: <545066@nixpkgs.nixlore.dev>
References: <545066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545066/commits/f8e5095f9ba6d7bd40f4031c93f1cc27f57074a2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 3 +++
 pkgs/by-name/gt/gtk2/package.nix     | 8 ++++++++
 2 files changed, 11 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 6738c5f5c1c6..5c070e5316a8 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -158,6 +158,9 @@
 
 - `keycloak.plugins.scim-keycloak-user-storage-spi` has been removed. Upstream has moved the plugin into Keycloak itself as the experimental `ipatuura` federation provider and no longer maintains the standalone repository.
 
+- The `gtk2` package was marked broken because it will be removed in NixOS 27.05.
+  Any package using it must be migrated to `gtk3` or `gtk4` or it will also be removed in NixOS 27.05.
+
 - `services.mysql` now sets `root@localhost` authentication to `auth_socket` when used with `mysql` or `percona-server`.
   Existing deployments will also be adjusted if possible. See the [security advisory GHSA-6qxx-6rg8-c4p8](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-6qxx-6rg8-c4p8) for more information.
 
diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 3f05469c1afc..8ed381529e66 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -175,5 +175,13 @@ stdenv.mkDerivation (finalAttrs: {
       "gdk-x11-2.0"
       "gtk+-x11-2.0"
     ];
+    problems.broken = {
+      message = ''
+        gtk2 will be removed because because its final release 2.24.33 happened in December 2020.
+        Packages using it should be migrated to gtk3 or gtk4 before NixOS 27.05.
+      '';
+      urls = [ "https://github.com/NixOS/nixpkgs/issues/410814" ];
+    };
+
   };
 })
