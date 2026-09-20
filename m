From: =?utf-8?q?Isma=C3=ABl_Bouya?= <ismael.bouya@normalesup.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sympa: fix static_content copy
Date: Sun, 20 Sep 2026 10:48:29 +0000
Message-ID: <565203.patch.7da68e5b88e7@nixpkgs.nixlore.dev>
In-Reply-To: <565203@nixpkgs.nixlore.dev>
References: <565203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565203/commits/7da68e5b88e7d9d6004afb6fcc42b93ed6c41d8c
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current situation is broken due to the "e" rule: it prevents the R
rule from running, so as soon as it is created the first time it will
never get rewritten later.

The only solution I found was to list all the directories that can
effectively be written by wwwsympa (only two, pictures and css) and
separate them out.
---
 nixos/modules/services/mail/sympa.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
index bf3af5af97ed..c1e2330f80a0 100644
--- a/nixos/modules/services/mail/sympa.nix
+++ b/nixos/modules/services/mail/sympa.nix
@@ -457,10 +457,12 @@ in
       "f  ${dataDir}/sympa_transport   0600 ${user} ${group} - -"
 
       # force-copy static_content so it's up to date with package
-      # set permissions for wwsympa which needs write access (...)
-      "R  ${dataDir}/static_content    -    -       -        - -"
-      "C  ${dataDir}/static_content    0711 ${user} ${group} - ${pkg}/var/lib/sympa/static_content"
-      "e  ${dataDir}/static_content/*  0711 ${user} ${group} - -"
+      # set permissions for wwsympa which needs write access to css and
+      # pictures. All the other paths are recopied from pkg content.
+      "d  ${dataDir}/static_content/css      0711 ${user} ${group} - -"
+      "d  ${dataDir}/static_content/pictures 0711 ${user} ${group} - -"
+      "R  ${dataDir}/static_content          -    -       -        - -"
+      "C+ ${dataDir}/static_content          0711 ${user} ${group} - ${pkg}/var/lib/sympa/static_content"
 
       "d  /run/sympa                   0755 ${user} ${group} - -"
     ]
