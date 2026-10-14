From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs30-macport: patch CVE-2026-108976
Date: Wed, 14 Oct 2026 13:51:18 +0000
Message-ID: <574014.patch.3890f457ce69@nixpkgs.nixlore.dev>
In-Reply-To: <574014@nixpkgs.nixlore.dev>
References: <574014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574014/commits/3890f457ce69d4e7fde29f1fc7b4902559e7c775
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incomplete fix for Emacs CVE-2026-79992

Wonyoung Jung of 78ResearchLab, using their PatchHawk tool, discovered
that the fix for CVE-2026-79992 was incomplete.

The tramp-user-regexp failed to check for some additional problematic
characters in user names, meaning that exploitation was still possible.

The attached patch by TRAMP maintainer Michael Albinus addresses the
problem.  It will be included in Emacs 31.2 though that won't be
released soon.

Message and patch taken from:
https://www.openwall.com/lists/oss-security/2026/10/11/1

Ref: #573231, #573262
(cherry picked from commit b9cb25e75aa47f6d0469bb48d49bc17ef37bdf76)
---
 pkgs/applications/editors/emacs/sources.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 5b598f1fc991..5cd68f6ad0c0 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -195,6 +195,15 @@ in
         url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=abc802ee2eb0b1663349ddf22a461f8e54a383fb";
         hash = "sha256-ViRD4E27WDs7lLO6YPNroMo3Zq5/ASqMlmNtVI1V/Lo=";
       })
+      (fetchpatch {
+        name = "CVE-2026-108976.patch";
+        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=044b0203267db3b7912325d076d79a79000afe75";
+        hash = "sha256-kHS75QQhYun5tgZQ7FEQHp95URW0E4iY6MDk1wQBxVk=";
+        includes = [
+          "lisp/net/tramp-archive.el"
+          "lisp/net/tramp.el"
+        ];
+      })
     ];
   });
 }
