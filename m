From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Sun, 05 Oct 2025 21:57:49 +0000
Message-ID: <431477.c3369359661@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#issuecomment-3369359661
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is difficult. The reason this breaks is because it uses linuxHeaders -> fakeroot -> libcap -> pam -> systemd-minimal -> a bunch of crap.
Adding optionals based on `hostPlatform.isAndroid` does not work, because this is for *native inputs*. Adding optionals depending on `targetPlatform.isAndroid` technically works, but means our caches are basically useless for android crosscompiling, even for the host tools.
One potential fix i could think of:
```diff
diff --git a/pkgs/by-name/fa/fakeroot/package.nix b/pkgs/by-name/fa/fakeroot/package.nix
index ae9883af71f1..81ecb3122d49 100644
--- a/pkgs/by-name/fa/fakeroot/package.nix
+++ b/pkgs/by-name/fa/fakeroot/package.nix
@@ -12,7 +12,9 @@
   autoreconfHook,
   po4a,
 }:
-
+let
+  libcap' = libcap.override { usePam = false; };
+in
 stdenv.mkDerivation (finalAttrs: {
   version = "1.37.1.2";
   pname = "fakeroot";
@@ -51,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     po4a
   ];
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux libcap;
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux libcap';
 
   postUnpack = ''
     sed -i \
```

I ran into this issue a couple times before. I believe fakeroot does not need the pam capabilities to do its thing. This would cost an additional libcap build without pam, but cleanly fix this whole class of issues where `linuxHeaders` would depend on systemd. We don't have maintainers for fakeroot, but i can go ask on matrix if anyone has a better idea.
