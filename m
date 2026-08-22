From: =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: enable the "arch" program
Date: Sat, 22 Aug 2026 07:40:57 +0000
Message-ID: <555317.patch.79c31e316f91@nixpkgs.nixlore.dev>
In-Reply-To: <555317@nixpkgs.nixlore.dev>
References: <555317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555317/commits/79c31e316f91458151ac6f79d0b5a79f3f764f46
X-GitHub-Login: WOnder93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some scripts that rely on it and I can't see any obvious reason
why it shouldn't be included. I tried installing busybox and
uutils-coreutils-noprefix as alternatives, but both of them break other
things on my system.
---
 pkgs/by-name/co/coreutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
index 696a0844475e..ff1ff75822ee 100644
--- a/pkgs/by-name/co/coreutils/package.nix
+++ b/pkgs/by-name/co/coreutils/package.nix
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-packager=https://nixos.org"
     "--with-selinux"
-    "--enable-install-program=kill,uptime"
+    "--enable-install-program=arch,kill,uptime"
   ]
   ++ optional (singleBinary != false) (
     "--enable-single-binary" + optionalString (isString singleBinary) "=${singleBinary}"
@@ -260,7 +260,7 @@ stdenv.mkDerivation (finalAttrs: {
       }{chroot,env,install,nice,nohup,runcon,sort,split,${stdbuf}timeout}
       execer cannot bin/${
         if withPrefix then "g" else ""
-      }{[,b2sum,base32,base64,basename,basenc,cat,chcon,chgrp,chmod,chown,cksum,comm,cp,csplit,cut,date,dd,df,dir,dircolors,dirname,du,echo,expand,expr,factor,false,fmt,fold,groups,head,hostid,id,join,kill,link,ln,logname,ls,md5sum,mkdir,mkfifo,mknod,mktemp,mv,nl,nproc,numfmt,od,paste,pathchk,pinky,pr,printenv,printf,ptx,pwd,readlink,realpath,rm,rmdir,seq,sha1sum,sha224sum,sha256sum,sha384sum,sha512sum,shred,shuf,sleep,stat,stty,sum,sync,tac,tail,tee,test,touch,tr,true,truncate,tsort,tty,uname,unexpand,uniq,unlink,uptime,users,vdir,wc,who,whoami,yes}
+      }{[,arch,b2sum,base32,base64,basename,basenc,cat,chcon,chgrp,chmod,chown,cksum,comm,cp,csplit,cut,date,dd,df,dir,dircolors,dirname,du,echo,expand,expr,factor,false,fmt,fold,groups,head,hostid,id,join,kill,link,ln,logname,ls,md5sum,mkdir,mkfifo,mknod,mktemp,mv,nl,nproc,numfmt,od,paste,pathchk,pinky,pr,printenv,printf,ptx,pwd,readlink,realpath,rm,rmdir,seq,sha1sum,sha224sum,sha256sum,sha384sum,sha512sum,shred,shuf,sleep,stat,stty,sum,sync,tac,tail,tee,test,touch,tr,true,truncate,tsort,tty,uname,unexpand,uniq,unlink,uptime,users,vdir,wc,who,whoami,yes}
     '';
   }
   // optionalAttrs (singleBinary == false) {
