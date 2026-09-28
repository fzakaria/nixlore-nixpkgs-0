From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] emacs: run checkdoc when building files of withPackages test
Date: Mon, 28 Sep 2026 02:02:54 +0000
Message-ID: <567720.patch.053a0dbb9022@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/053a0dbb90224a8aff29ee259d6488ff481521b8
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper-test/default.nix    | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 0d029212e58f..92467db6db6d 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -39,6 +39,12 @@ let
           emacs --batch \
             --funcall=package-activate-all \
             --funcall=package-lint-batch-and-exit "{}"
+
+        lintEachFile \
+          emacs --batch \
+            "{}" \
+            --eval='(setopt checkdoc-arguments-in-order-flag t)' \
+            --funcall=checkdoc-batch
       '';
     };
 in
