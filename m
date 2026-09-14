From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] emacs: support ERT test selector in withPackages test
Date: Mon, 14 Sep 2026 11:26:17 +0000
Message-ID: <563175.patch.778a5ee1749f@nixpkgs.nixlore.dev>
In-Reply-To: <563175@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175/commits/778a5ee1749ffa2ef764abeebdda8faac1176d61
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/tests/with-packages.nix       | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
index b59f8d26ecfd..71d6beb7cf76 100644
--- a/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
+++ b/pkgs/applications/editors/emacs/build-support/tests/with-packages.nix
@@ -55,6 +55,8 @@ let
       EMACS_TEST_VERBOSE = 1; # make ERT output verbose
     };
     text = ''
+      testSelector="''${1-t}"
+
       # Give Emacs a HOME to emulate a real user environment.
       HOME="$PWD"
 
@@ -63,7 +65,7 @@ let
 
       emacs --batch --load=with-packages \
         --eval="(setq with-packages-non-batch-emacs-socket \"$nonBatchEmacsSocket\")" \
-        --funcall=ert-run-tests-batch-and-exit
+        --eval="(ert-run-tests-batch-and-exit $testSelector)"
     '';
   };
 in
