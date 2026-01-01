From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroc-ice: fix build failure with GCC 15
Date: Thu, 01 Jan 2026 17:49:30 +0000
Message-ID: <475970.patch.7452c55ef66d@nixpkgs.nixlore.dev>
In-Reply-To: <475970@nixpkgs.nixlore.dev>
References: <475970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475970/commits/7452c55ef66dc80d5f3d26a413f145afd8c3c513
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zeroc-ice/func-params-and-keywords.patch  | 53 +++++++++++++++++++
 pkgs/by-name/ze/zeroc-ice/package.nix         |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ze/zeroc-ice/func-params-and-keywords.patch

diff --git a/pkgs/by-name/ze/zeroc-ice/func-params-and-keywords.patch b/pkgs/by-name/ze/zeroc-ice/func-params-and-keywords.patch
new file mode 100644
index 000000000000..9f855efe961c
--- /dev/null
+++ b/pkgs/by-name/ze/zeroc-ice/func-params-and-keywords.patch
@@ -0,0 +1,53 @@
+diff --git a/main.c b/main.c
+index 54a62b2..44265ad 100644
+--- a/main.c
++++ b/main.c
+@@ -302,7 +302,7 @@ int     mcpp_lib_main
+     inc_dirp = &null;   /* Initialize to current (null) directory   */
+     cur_fname = cur_fullname = "(predefined)";  /* For predefined macros    */
+     init_defines();                         /* Predefine macros     */
+-    mb_init(TRUE);      /* Should be initialized prior to get options   */
++    mb_init();      /* Should be initialized prior to get options   */
+     do_options( argc, argv, &in_file, &out_file);   /* Command line options */
+ 
+     /* Open input file, "-" means stdin.    */
+diff --git a/system.c b/system.c
+index a3501f9..18d35a9 100644
+--- a/system.c
++++ b/system.c
+@@ -1734,7 +1734,7 @@ static int  open_file(
+     if (! fullname)                 /* Non-existent or directory    */
+         return  FALSE;
+     if (included( fullname))        /* Once included    */
+-        goto  true;
++        goto  TRUE_LABEL;
+ 
+     if ((max_open != 0 && max_open <= include_nest)
+                             /* Exceed the known limit of open files */
+@@ -1761,12 +1761,12 @@ static int  open_file(
+         if ((fp = mcpp_fopen( fullname, "r")) == NULL) {
+             file->fp = mcpp_fopen( cur_fullname, "r");
+             fseek( file->fp, file->pos, SEEK_SET);
+-            goto  false;
++            goto  FALSE_LABEL;
+         }
+         if (max_open == 0)      /* Remember the limit of the system */
+             max_open = include_nest;
+     } else if (fp == NULL)                  /* No read permission   */
+-        goto  false;
++        goto  FALSE_LABEL;
+     /* Truncate buffer of the includer to save memory   */
+     len = (int) (file->bptr - file->buffer);
+     if (len) {
+@@ -1798,9 +1798,9 @@ static int  open_file(
+     if (mkdep && ((mkdep & MD_SYSHEADER) || ! infile->sys_header))
+         put_depend( fullname);          /* Output dependency line   */
+ 
+-true:
++TRUE_LABEL:
+     return  TRUE;
+-false:
++FALSE_LABEL:
+     free( fullname);
+     return  FALSE;
+ }
diff --git a/pkgs/by-name/ze/zeroc-ice/package.nix b/pkgs/by-name/ze/zeroc-ice/package.nix
index 9331ac1502a6..b89fd88448f4 100644
--- a/pkgs/by-name/ze/zeroc-ice/package.nix
+++ b/pkgs/by-name/ze/zeroc-ice/package.nix
@@ -24,6 +24,8 @@ let
       sha256 = "1psryc2ql1cp91xd3f8jz84mdaqvwzkdq2pr96nwn03ds4cd88wh";
     };
 
+    patches = [ ./func-params-and-keywords.patch ];
+
     configureFlags = [ "--enable-mcpplib" ];
     installFlags = [ "PREFIX=$(out)" ];
   };
