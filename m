From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs31: backport ACE mitigation for bug#80574
Date: Tue, 11 Aug 2026 14:16:49 +0000
Message-ID: <551508.patch.b88ffd602592@nixpkgs.nixlore.dev>
In-Reply-To: <551508@nixpkgs.nixlore.dev>
References: <551508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551508/commits/b88ffd602592d235b96835d2e1b0ffb3358e439e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://eshelyaron.com/posts/2026-08-06-emacs-arbitrary-code-execution-returns.html
---
 pkgs/applications/editors/emacs/sources.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 995e28d298e9..884daa40a987 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -111,6 +111,13 @@ in
     variant = "mainline";
     rev = "emacs-31.0.91";
     hash = "sha256-3nvCiLiEtII1C57CLfDIbVqhiwadYViF9Nv32yDtLIQ=";
+    patches = fetchpatch: [
+      (fetchpatch {
+        name = "nullify-read-symbol-shorthands-around-risky-intern-calls-80574.patch";
+        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=8466eb44991707d128110bdc549fad14c8e1d61e";
+        hash = "sha256-SyRCay2MahCJovtzBHA9M1H9hXhtD5IG3ZFSEUwaWlg=";
+      })
+    ];
   });
 
   emacs30 = import ./make-emacs.nix (mkArgs {
