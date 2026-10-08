From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openapv: 0.2.1.3 -> 1.1.2.0
Date: Thu, 08 Oct 2026 02:50:11 +0000
Message-ID: <571443.r5450780279@nixpkgs.nixlore.dev>
In-Reply-To: <571443@nixpkgs.nixlore.dev>
References: <571443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571443#pullrequestreview-5450780279
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

read through the diff and changelog, and in principle, this seems fine for unstable. however,,,,,

unfortunately, the whole non-breaking thing seems to be a bit of a lie: this causes `ffmpeg-headless` to fail to build, which is something of a dealbreaker. it fails with
```
In file included from libavcodec/liboapvenc.c:27:
/nix/store/cgb7sfd31gjkn6vvl1fawvdm96cgx8my-openapv-1.1.2.0/include/oapv/oapv.h:778:49: note: expected 'oapvm_cdesc_t *' {aka 'struct oapvm_cdesc *'} but argument is of type 'int *'
  778 | OAPV_EXPORT oapvm_t oapvm_create(oapvm_cdesc_t *cdesc, int *err);
      |                                  ~~~~~~~~~~~~~~~^~~~~
libavcodec/liboapvenc.c:512:16: error: too few arguments to function 'oapvm_create'; expected 2, have 1
  512 |     apv->mid = oapvm_create(&ret);
      |                ^~~~~~~~~~~~
/nix/store/cgb7sfd31gjkn6vvl1fawvdm96cgx8my-openapv-1.1.2.0/include/oapv/oapv.h:778:21: note: declared here
  778 | OAPV_EXPORT oapvm_t oapvm_create(oapvm_cdesc_t *cdesc, int *err);
      |                     ^~~~~~~~~~~~
make: *** [ffbuild/common.mak:83: libavcodec/liboapvenc.o] Error 1
make: *** Waiting for unfinished jobs....
```

i believe we'll need to backport something like https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/c54710db21c1827dbc3e47658a562525af0fe528.

something like this should do
```patch
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index c5fdcfc1d1..793ebd54e8 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -510,6 +510,15 @@
           url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/a5d4c398b411a00ac09d8fe3b66117222323844c";
           hash = "sha256-peIXXU5+5DRQc3Xdpz5V+xIN7Vohs0Dlal6mHiMryXc=";
         })
+      ]
+      ++ optionals (lib.versionAtLeast version "8") [
+        # compatibility with openapv 1.1. remove when >8.1.3 and >9.0.2
+        # https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/24663
+        (fetchpatch2 {
+          name = "openapv-1.1-compat.patch";
+          url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/c54710db21c1827dbc3e47658a562525af0fe528.patch";
+          hash = "sha256-ENpPDEHtl3kj/UF52hfV+LwvO7CUaK8UvTy+OAYlWFw=";
+        })
       ];

     configurePlatforms = [ ];
```

NOTE: i am testing this rebased onto 7dda3de9f044d550168727a7746d121ed2cb64ec, the merge-base of master and staging at time of writing. i tried cherry-picking #567509 onto the branch i'm testing on, and it didn't seem to help fix this. i unfortunately do not have the resources to build all the deps of ffmpeg-headless up from stdenv right now to test this on the actual latest staging. if you've tested on actual latest staging and this is fine, then disregard this
