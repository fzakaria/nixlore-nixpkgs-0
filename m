From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mattermost: remove buildPlugin npm-lockfile-fix hook that never ran
Date: Fri, 04 Dec 2026 14:33:41 +0000
Message-ID: <597520.patch.fb6319b6e657@nixpkgs.nixlore.dev>
In-Reply-To: <597520@nixpkgs.nixlore.dev>
References: <597520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597520/commits/fb6319b6e6579fa4538242f74102dc212f311e85
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchNpmDeps ignores postFetch, so the hook has never run. Plugins whose
lockfile needs fixing can run npm-lockfile-fix in the postFetch of their
src fetcher instead.
---
 pkgs/by-name/ma/mattermost/build-plugin.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/build-plugin.nix b/pkgs/by-name/ma/mattermost/build-plugin.nix
index 10ef34d65bc6..d54e6592c827 100644
--- a/pkgs/by-name/ma/mattermost/build-plugin.nix
+++ b/pkgs/by-name/ma/mattermost/build-plugin.nix
@@ -9,7 +9,6 @@
   gotestsum,
   fetchNpmDeps,
   npmHooks,
-  npm-lockfile-fix,
 }:
 
 {
@@ -76,9 +75,6 @@ buildGoModule (
           src = "${src}/webapp";
           hash = npmDepsHash;
           forceGitDeps = true;
-          postFetch = ''
-            ${lib.getExe npm-lockfile-fix} package-lock.json
-          '';
         }
       else
         null;
