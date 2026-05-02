From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phrasendrescher: fix build with gcc15
Date: Sat, 02 May 2026 18:33:14 +0000
Message-ID: <515934.patch.0c1077812b02@nixpkgs.nixlore.dev>
In-Reply-To: <515934@nixpkgs.nixlore.dev>
References: <515934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515934/commits/0c1077812b026206981a32b16153b9dd5afd6e98
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ph/phrasendrescher/fix-prototypes.patch   | 26 +++++++++++++++++++
 pkgs/by-name/ph/phrasendrescher/package.nix   |  5 ++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ph/phrasendrescher/fix-prototypes.patch

diff --git a/pkgs/by-name/ph/phrasendrescher/fix-prototypes.patch b/pkgs/by-name/ph/phrasendrescher/fix-prototypes.patch
new file mode 100644
index 000000000000..3c85884da48f
--- /dev/null
+++ b/pkgs/by-name/ph/phrasendrescher/fix-prototypes.patch
@@ -0,0 +1,26 @@
+diff --git a/src/rewriter.c b/src/rewriter.c
+index f8c72bf..9c95e7e 100644
+--- a/src/rewriter.c
++++ b/src/rewriter.c
+@@ -64,7 +64,7 @@ int rewriter_get(char *word)
+     	
+ 	if (word == '\0') {
+ 		*original_word = '\0';
+-		rewriter_reset(rule_set);
++		rewriter_reset();
+ 		return 0;
+ 	}
+ 	
+diff --git a/src/utils.h b/src/utils.h
+index c20ac5c..b8fe00a 100644
+--- a/src/utils.h
++++ b/src/utils.h
+@@ -33,7 +33,7 @@
+ 
+ void	prepare_tty();
+ void	reset_tty();
+-void	handle_user_input();
++void	handle_user_input(int worker_num);
+ void	set_verbose();
+ 
+ void	verbose_printf(const char *fmt, ...);
diff --git a/pkgs/by-name/ph/phrasendrescher/package.nix b/pkgs/by-name/ph/phrasendrescher/package.nix
index a354719fc240..e73265c4f75b 100644
--- a/pkgs/by-name/ph/phrasendrescher/package.nix
+++ b/pkgs/by-name/ph/phrasendrescher/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "18vg6h294219v14x5zqm8ddmq5amxlbz7pw81lcmpz8v678kwyph";
   };
 
+  patches = [
+    # gcc15
+    ./fix-prototypes.patch
+  ];
+
   postPatch = ''
     substituteInPlace configure \
       --replace 'SSL_LIB="ssl"' 'SSL_LIB="crypto"'
