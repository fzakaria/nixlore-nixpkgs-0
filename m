From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] emacs: comment the non-ideal sleep-for in withPackages test
Date: Tue, 01 Sep 2026 18:30:21 +0000
Message-ID: <558880.patch.78358ed97068@nixpkgs.nixlore.dev>
In-Reply-To: <558880@nixpkgs.nixlore.dev>
References: <558880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558880/commits/78358ed9706872cb14b8e06ddbd8d518f906f7dd
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/build-support/wrapper-test/with-packages.el  | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index fe0a9c270642..50715f7e5d27 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -159,6 +159,9 @@ This is a regression test for URL `https://github.com/NixOS/nixpkgs/pull/538964'
   (if (not (native-comp-available-p))
       (list t)
     ;; Give Emacs some time to generate JIT native-comp results.
+    ;; It is possible that this test passes even if there is JIT native-comp
+    ;; because we use a hardcoded time span as the synchronization point.
+    ;; Ideally, we should use a more robust synchronization point.
     (sleep-for 2.5)
     (list (not (cl-loop for buffer being each buffer
                         thereis (string= (buffer-name buffer)
