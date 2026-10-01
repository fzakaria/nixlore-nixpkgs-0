From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretalx: fix missing localization files
Date: Thu, 01 Oct 2026 20:40:02 +0000
Message-ID: <569168.patch.b207baacdc6a@nixpkgs.nixlore.dev>
In-Reply-To: <569168@nixpkgs.nixlore.dev>
References: <569168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569168/commits/b207baacdc6aded971c1e7bc00f1ff2ec5f24036
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running rebuild (includes compilemessages) in preBuild makes the builder
not install any generated files. The result is that we were missing all
.mo files and translation fell back to the msg id everywhere.
---
 pkgs/by-name/pr/pretalx/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 269d88566812..4c5a53cb059f 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -145,7 +145,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       psycopg2
     ];
   };
-  postBuild = ''
+
+  preBuild = ''
     # Generate all static files and translations, see
     # https://docs.pretalx.org/administrator/commands.html#python-m-pretalx-rebuild
     PYTHONPATH=$PYTHONPATH:./src python -m pretalx rebuild
