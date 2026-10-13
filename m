From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: patch CVE-2026-108976
Date: Tue, 13 Oct 2026 02:47:09 +0000
Message-ID: <573455.patch.0c4f0f11281f@nixpkgs.nixlore.dev>
In-Reply-To: <573455@nixpkgs.nixlore.dev>
References: <573455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573455/commits/0c4f0f11281f6db9afb22791b3b91305864db98c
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

Ref: #573231
(cherry picked from commit 68665701b8fc11f1c0066b433501234a039814b7)
---
 pkgs/applications/editors/emacs/sources.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 2874c94e8de3..5b598f1fc991 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -141,6 +141,15 @@ in
         url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/30.2/05_all_tramp.patch?id=2a6292f81affedcc468c594c60808e652ae87118";
         hash = "sha256-WMjTscIuOXakuTO2H+w/Hd61V61V6ZrLh9WPMd58l+M=";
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
       (fetchpatch {
         name = "CVE-2024-53920.patch";
         url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=abc802ee2eb0b1663349ddf22a461f8e54a383fb";
