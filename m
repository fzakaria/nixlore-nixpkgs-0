From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lisp-modules: set meta.generated
Date: Sun, 26 Apr 2026 22:56:38 +0000
Message-ID: <513810.patch.46ecf9726695@nixpkgs.nixlore.dev>
In-Reply-To: <513810@nixpkgs.nixlore.dev>
References: <513810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513810/commits/46ecf9726695ab7250301887633031b8dee29223
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/import/database/sqlite.lisp | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/lisp-modules/import/database/sqlite.lisp b/pkgs/development/lisp-modules/import/database/sqlite.lisp
index f2b15e5ccad6..df194511d428 100644
--- a/pkgs/development/lisp-modules/import/database/sqlite.lisp
+++ b/pkgs/development/lisp-modules/import/database/sqlite.lisp
@@ -170,6 +170,7 @@ in lib.makeScope pkgs.newScope (self: {")
                           ,@(when (or (find #\/ name)
                                       (find name +broken-packages+ :test #'string=))
                               '(("broken" (:symbol "true"))))
+                          '(("generated" (:symbol "true")))
                           ,@(unless (find name hydra:+allowlist+ :test #'string=)
                               '(("hydraPlatforms" (:list)))))))))))))
       (format f "~%})~%"))))
