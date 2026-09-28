From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] emacs: reduce closure size of withPackages test
Date: Mon, 28 Sep 2026 02:02:43 +0000
Message-ID: <567720.patch.c27865a9cbcc@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/c27865a9cbcc821d67789b1a0efebe84cc8ed717
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cowsay has a 3 times larger closure than hello.  Notably, cowsay
depends on perl.

Build-time closure:

  $ nix build github:NixOS/nixpkgs/nixos-24.11#hello --dry-run
  these 5 paths will be fetched (6.8 MiB download, 31.3 MiB unpacked):
    /nix/store/5m9amsvvh2z8sl7jrnc87hzy21glw6k1-glibc-2.40-66
    /nix/store/hwz2l7ihv2skq7gr5l3paavs3rr9il7z-hello-2.12.1
    /nix/store/c47b963idja6h1d8n91pf28v2jcq96kp-libidn2-2.3.7
    /nix/store/2745pvn6cv32yn9gp2rlqiqhqgs01pb5-libunistring-1.2
    /nix/store/y4d9iir0yqmrcswaqfi368d8m1rkv14s-xgcc-13.3.0-libgcc

  $ nix build github:NixOS/nixpkgs/nixos-24.11#cowsay --dry-run
  these 16 paths will be fetched (18.9 MiB download, 101.0 MiB unpacked):
    /nix/store/b5m28ldipl5wlhzh92jlcl1r1qph3a7k-acl-2.3.2
    /nix/store/kg3qpx6z28js0ycsssgnp7awxcjyv1c6-attr-2.5.2
    /nix/store/mjhcjikhxps97mq5z54j4gjjfzgmsir5-bash-5.2p37
    /nix/store/f8bb29v1w8mhkkxc15xan6mxvbkcbg3s-coreutils-9.5
    /nix/store/bjb2xx943rkfl0r6x7wgp2069zym5wwi-cowsay-3.8.3
    /nix/store/aiwb07brfbdk3v9dmhfpl71lv27yi6ic-cowsay-3.8.3-man
    /nix/store/hh698a2nnpqr47lh52n26wi8fiah3hid-gcc-13.3.0-lib
    /nix/store/mkhhjfg2isjbfx87dz191bzpnwx1bbr9-gcc-13.3.0-libgcc
    /nix/store/5m9amsvvh2z8sl7jrnc87hzy21glw6k1-glibc-2.40-66
    /nix/store/6r9c4fhs945br8y1nmcy3xrnnm2dj00n-gmp-with-cxx-6.3.0
    /nix/store/c47b963idja6h1d8n91pf28v2jcq96kp-libidn2-2.3.7
    /nix/store/2745pvn6cv32yn9gp2rlqiqhqgs01pb5-libunistring-1.2
    /nix/store/iissy6zslzyb85rzjgq4waag9dixvv6s-libxcrypt-4.4.36
    /nix/store/hfzprd964nzxk9axsaaffm0ql4lrpvra-perl-5.40.0
    /nix/store/y4d9iir0yqmrcswaqfi368d8m1rkv14s-xgcc-13.3.0-libgcc
    /nix/store/b6mjyiadysqlh7nps52faznnqmp32604-zlib-1.3.1

Runtime closure:

  $ nix path-info -rSsh github:NixOS/nixpkgs/nixos-24.11#hello
  /nix/store/2745pvn6cv32yn9gp2rlqiqhqgs01pb5-libunistring-1.2  	  1.8 MiB	  1.8 MiB
  /nix/store/c47b963idja6h1d8n91pf28v2jcq96kp-libidn2-2.3.7     	352.6 KiB	  2.1 MiB
  /nix/store/y4d9iir0yqmrcswaqfi368d8m1rkv14s-xgcc-13.3.0-libgcc	155.9 KiB	155.9 KiB
  /nix/store/5m9amsvvh2z8sl7jrnc87hzy21glw6k1-glibc-2.40-66     	 28.8 MiB	 31.1 MiB
  /nix/store/hwz2l7ihv2skq7gr5l3paavs3rr9il7z-hello-2.12.1      	221.2 KiB	 31.3 MiB

  $ nix path-info -rSsh github:NixOS/nixpkgs/nixos-24.11#cowsay
  /nix/store/2745pvn6cv32yn9gp2rlqiqhqgs01pb5-libunistring-1.2  	  1.8 MiB	  1.8 MiB
  /nix/store/c47b963idja6h1d8n91pf28v2jcq96kp-libidn2-2.3.7     	352.6 KiB	  2.1 MiB
  /nix/store/y4d9iir0yqmrcswaqfi368d8m1rkv14s-xgcc-13.3.0-libgcc	155.9 KiB	155.9 KiB
  /nix/store/5m9amsvvh2z8sl7jrnc87hzy21glw6k1-glibc-2.40-66     	 28.8 MiB	 31.1 MiB
  /nix/store/mkhhjfg2isjbfx87dz191bzpnwx1bbr9-gcc-13.3.0-libgcc 	155.9 KiB	155.9 KiB
  /nix/store/hh698a2nnpqr47lh52n26wi8fiah3hid-gcc-13.3.0-lib    	  8.7 MiB	 39.9 MiB
  /nix/store/6r9c4fhs945br8y1nmcy3xrnnm2dj00n-gmp-with-cxx-6.3.0	749.0 KiB	 40.6 MiB
  /nix/store/aiwb07brfbdk3v9dmhfpl71lv27yi6ic-cowsay-3.8.3-man  	  4.3 KiB	  4.3 KiB
  /nix/store/kg3qpx6z28js0ycsssgnp7awxcjyv1c6-attr-2.5.2        	 90.6 KiB	 31.2 MiB
  /nix/store/b5m28ldipl5wlhzh92jlcl1r1qph3a7k-acl-2.3.2         	125.2 KiB	 31.3 MiB
  /nix/store/b6mjyiadysqlh7nps52faznnqmp32604-zlib-1.3.1        	125.2 KiB	 31.2 MiB
  /nix/store/f8bb29v1w8mhkkxc15xan6mxvbkcbg3s-coreutils-9.5     	  1.4 MiB	 42.3 MiB
  /nix/store/iissy6zslzyb85rzjgq4waag9dixvv6s-libxcrypt-4.4.36  	128.0 KiB	 31.2 MiB
  /nix/store/hfzprd964nzxk9axsaaffm0ql4lrpvra-perl-5.40.0       	 56.9 MiB	 99.4 MiB
  /nix/store/mjhcjikhxps97mq5z54j4gjjfzgmsir5-bash-5.2p37       	  1.6 MiB	 32.6 MiB
  /nix/store/bjb2xx943rkfl0r6x7wgp2069zym5wwi-cowsay-3.8.3      	 45.2 KiB	101.0 MiB
---
 .../editors/emacs/build-support/wrapper-test/default.nix      | 4 ++--
 .../editors/emacs/build-support/wrapper-test/with-packages.el | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 7d85d6e9ca10..e1e989acf06c 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -1,7 +1,7 @@
 {
   runCommand,
   emacs,
-  cowsay,
+  hello,
   replaceVars,
 }:
 
@@ -25,7 +25,7 @@ runCommand "test-emacs-withPackages-wrapper"
         }) epkgs.melpaBuild)
         (mkEpkg "early-default" ./early-default.el epkgs.melpaBuild)
         (mkEpkg "default" ./default.el epkgs.melpaBuild)
-        cowsay
+        hello
         (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
       ]))
     ];
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
index ee6cdcf322b5..338469032ea3 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/with-packages.el
@@ -80,9 +80,9 @@ which is generated by nix when building this elisp package."
 
 (ert-deftest with-packages-binaries-of-requested-packages-are-available ()
   (ert-info ("find binary via PATH")
-    (should (equal (call-process-shell-command "cowsay") 0)))
+    (should (equal (call-process-shell-command "hello") 0)))
   (ert-info ("find binary via exec-path")
-    (should (executable-find "cowsay")))
+    (should (executable-find "hello")))
   (ert-info ("each item is unique")
     (cl-flet ((item-should-be-unique (items)
                 (should (equal items
