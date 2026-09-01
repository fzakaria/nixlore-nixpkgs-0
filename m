From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] emacs: reduce side effects in withPackages test
Date: Tue, 01 Sep 2026 18:30:18 +0000
Message-ID: <558880.patch.965f781b5895@nixpkgs.nixlore.dev>
In-Reply-To: <558880@nixpkgs.nixlore.dev>
References: <558880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558880/commits/965f781b5895804f0adf356b6af566315ddae66f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`require' has side effects such as defining new functions.
---
 .../emacs/build-support/wrapper-test/with-packages.el     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index bc25e8ccc1d1..b000c835f147 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -11,13 +11,13 @@
 ;;;; Tests that can be run in a batch Emacs
 
 (ert-deftest with-packages-requested-packages-are-available ()
-  (should (require 'dash nil t))
-  (should (require 'flx-ido nil t)))
+  (should (package-installed-p 'dash))
+  (should (package-installed-p 'flx-ido)))
 
 (ert-deftest with-packages-deps-of-requested-packages-are-available ()
   "Test https://github.com/NixOS/nixpkgs/issues/388829."
-  (should (require 'flx nil t))
-  (should (require 'flx-ido nil t)))
+  (should (package-installed-p 'flx))
+  (should (package-installed-p 'flx-ido)))
 
 (ert-deftest with-packages-info-manual-of-requested-packages-is-available ()
   "Test https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105."
