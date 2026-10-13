From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs30-macport: patch CVE-2026-108976
Date: Tue, 13 Oct 2026 03:28:51 +0000
Message-ID: <573469.patch.b9cb25e75aa4@nixpkgs.nixlore.dev>
In-Reply-To: <573469@nixpkgs.nixlore.dev>
References: <573469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573469/commits/b9cb25e75aa47f6d0469bb48d49bc17ef37bdf76
X-GitHub-Login: panchoh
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
---
 pkgs/applications/editors/emacs/sources.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index d237258be207..9f140f171e85 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -152,6 +152,15 @@ in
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
