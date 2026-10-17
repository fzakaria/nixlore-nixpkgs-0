From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: backport tramp-get-connection-local-criteria
Date: Sat, 17 Oct 2026 22:15:32 +0000
Message-ID: <575423.patch.31f0b04b756f@nixpkgs.nixlore.dev>
In-Reply-To: <575423@nixpkgs.nixlore.dev>
References: <575423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575423/commits/31f0b04b756f110f330279c5dfd3dd61f4f8d78d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function is used in the CVE-2026-108976.patch.

Not-cherry-picked-because: master has Emacs 31 while stable has 30
---
 pkgs/applications/editors/emacs/sources.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 2fdcd4c8d5a1..621558561b84 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -155,6 +155,10 @@ in
         url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=abc802ee2eb0b1663349ddf22a461f8e54a383fb";
         hash = "sha256-ViRD4E27WDs7lLO6YPNroMo3Zq5/ASqMlmNtVI1V/Lo=";
       })
+      (builtins.path {
+        name = "backport-tramp-get-connection-local-criteria-30.patch";
+        path = ./backport-tramp-get-connection-local-criteria-30.patch;
+      })
     ];
   });
 
