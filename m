From: "Soup of the tomato kind" <43444191+Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] speechd: add shell patch
Date: Mon, 29 Dec 2025 23:44:50 +0000
Message-ID: <475177.patch.04b5dd91727b@nixpkgs.nixlore.dev>
In-Reply-To: <475177@nixpkgs.nixlore.dev>
References: <475177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475177/commits/04b5dd91727bb2b3c5b381739b18998eb2450f99
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patches /bin/bash issue with upstream file
---
 pkgs/by-name/sp/speechd/fix-shell.patch | 17 +++++++++++++++++
 pkgs/by-name/sp/speechd/package.nix     |  1 +
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/sp/speechd/fix-shell.patch

diff --git a/pkgs/by-name/sp/speechd/fix-shell.patch b/pkgs/by-name/sp/speechd/fix-shell.patch
new file mode 100644
index 000000000000..4c73f80e8db0
--- /dev/null
+++ b/pkgs/by-name/sp/speechd/fix-shell.patch
@@ -0,0 +1,17 @@
+diff --git a/src/modules/generic.c b/src/modules/generic.c
+index 8f1672c..9ab8c94 100644
+--- a/src/modules/generic.c
++++ b/src/modules/generic.c
+@@ -648,9 +650,9 @@ void _generic_child(TModuleDoublePipe dpipe, const size_t maxlen)
+ 					exit(EXIT_FAILURE);
+ 				} else if (pid == 0) {
+ 					// child, execute command
+-					ret = execl("/bin/bash", "bash", "-c", command, (char *) NULL);
+-					// catch missing bash
+-					DBG("Missing /bin/bash? (ret=%d error=%d) %s", ret, errno, strerror(errno));
++					ret = execl("/bin/sh", "sh", "-c", command, (char *) NULL);
++					// catch missing sh
++					DBG("Missing /bin/sh? (ret=%d error=%d) %s", ret, errno, strerror(errno));
+ 					exit(EXIT_FAILURE);
+ 				} else {
+ 					int status;
diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 1768b139638d..7c6bcf4f4107 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       # patch context
       bindir = null;
     })
+    ./fix-shell.patch
   ]
   ++ lib.optionals (withEspeak && espeak.mbrolaSupport) [
     # Replace FHS paths.
