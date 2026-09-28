From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] emacs: fix cl-lib require in withPackages test
Date: Mon, 28 Sep 2026 02:02:41 +0000
Message-ID: <567720.patch.a57468557326@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/a574685573268e7fed9bb12a22fbf413554856fc
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 88accc0c92639355ce8a1c62cfaac0e07bc09de9, besides cl-lib macros, we
started to use cl-lib function cl-remove-duplicates.  So we should
remove eval-when-compile from cl-lib require.
---
 .../editors/emacs/build-support/wrapper-test/with-packages.el   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index 30735966656d..ee6cdcf322b5 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -3,7 +3,7 @@
 ;;; Code:
 
 (require 'ert)
-(eval-when-compile (require 'cl-lib))
+(require 'cl-lib)
 (require 'server)
 (require 'info)
 
