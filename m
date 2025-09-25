From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.compat: fix LLVM builds
Date: Thu, 25 Sep 2025 11:22:53 +0000
Message-ID: <445833.rc2378759227@nixpkgs.nixlore.dev>
In-Reply-To: <445833.rc2376405615@nixpkgs.nixlore.dev>
References: <445833@nixpkgs.nixlore.dev> <445833.rc2376405615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445833#discussion_r2378759227
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
> @@ -90,6 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  NIX_LDFLAGS = lib.optionalString (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") "--undefined-version";

@alyssais it turns out that linux-pam master (c4a53492e1b7aebcf7a65a778d9e3a78f196d117) works fine, but fails for more interesting reasons anyway. Due to https://github.com/linux-pam/linux-pam/commit/a2de804e56618b839966120dae012f3c8d7aef82, I get build failure:

```
nix build .#legacyPackages.aarch64-linux.pkgsMusl.pkgsLLVM.pam --builders 'ssh-ng://nix-ssh@m2u.lan aarch64-linux - 32 - big-parallel'
warning: Git tree '/home/matthew/git/nixpkgs' is dirty
[2/0/6 built, 0.0 MiB DL] building linux-pam-aarch64-unknown-linux-musl-1.7.1-fuck (configurePherror: build of '/nix/store/yx5b5jwv5kqd3n85vsxrqg1p7sa4v3qv-linux-pam-aarch64-unknown-linux-musl-1.7.1-fuck.drv' on 'ssh-ng://nix-ssh@m2u.lan' failed: output '/nix/store/arlyx2jf3whv4nriy2kkh35igi5ijldb-linux-pam-aarch64-unknown-linux-musl-1.7.1-fuck' is not allowed to refer to the following paths:
         /nix/store/30ajjpxq4l7c51bsswggjrc9s4ldm58h-bash-interactive-aarch64-unknown-linux-musl-5.3p3
error: Cannot build '/nix/store/yx5b5jwv5kqd3n85vsxrqg1p7sa4v3qv-linux-pam-aarch64-unknown-linux-musl-1.7.1-fuck.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9z7pj1gx5dwgd2izzsmkdca9c1rndvma-linux-pam-aarch64-unknown-linux-musl-1.7.1-fuck-scripts
         /nix/store/arlyx2jf3whv4nriy2kkh35igi5ijldb-linux-pam-aarch64-unknown-linux-musl-1.7.1-fuck
         /nix/store/bc74688pm0bik0mbsrr6jhassj8wpxnd-linux-pam-aarch64-unknown-linux-musl-1.7.1-fuck-man
         /nix/store/zvsxkkbl06a3yi625szybqpwaisasyn9-linux-pam-aarch64-unknown-linux-musl-1.7.1-fuck-doc
```

Even with the following diff. I think merging the change from this PR is good for now, and we can remove it once updated to a newer version of linux-pam?

```diff
diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index bcb089570664..f2967431cbd6 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linux-pam";
-  version = "1.7.1";
+  version = "1.7.1-fuuu";
 
   src = fetchFromGitHub {
     owner = "linux-pam";
     repo = "linux-pam";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kANcwxifQz2tYPSrSBSFiYNTm51Gr10L/zroCqm8ZHQ=";
+    rev = "c4a53492e1b7aebcf7a65a778d9e3a78f196d117";
+    hash = "sha256-4qnX3ig3qNg1mCn4lMMT8HFk/c4TpEcHQmDd2ykgFOE=";
 
   };
 
@@ -90,10 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  NIX_LDFLAGS = lib.optionalString (
-    stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
-  ) "--undefined-version";
-
   mesonAutoFeatures = "auto";
   mesonFlags = [
     (lib.mesonEnable "logind" withLogind)
@@ -102,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "pam_unix" true)
     # (lib.mesonBool "pam-debug" true) # warning: slower execution due to debug makes VM tests fail!
     (lib.mesonOption "sysconfdir" "etc") # relative to meson prefix, which is $out
+    (lib.mesonOption "vendordir" "share") # relative to meson prefix, which is $out
     (lib.mesonEnable "elogind" false)
     (lib.mesonEnable "econf" false)
     (lib.mesonEnable "selinux" false)
```
