From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_wayfire_0.9.0_=E2=86=92_0.10.0?=
Date: Tue, 02 Sep 2025 09:00:23 +0000
Message-ID: <439031.c3244440710@nixpkgs.nixlore.dev>
In-Reply-To: <439031@nixpkgs.nixlore.dev>
References: <439031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439031#issuecomment-3244440710
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Right now my issue is it absolutely refuses to pick up on `drm_fourcc.h`, No such file or directory.
> >
> >
> > yeah it's supposed to be libdrm/drm_fourcc.h that can be substituted easily (it's in some plugin common cairo header)
>
> Ive been providing it to every input possible, and even tried `NIX_CFLAGS_COMPILE`, could you tell me more specifically how to do this?
```
@@ -71,6 +84,11 @@ stdenv.mkDerivation (finalAttrs: {
     doctest
   ];

+  postPatch = ''
+    substituteInPlace plugins/common/wayfire/plugins/common/cairo-util.hpp \
+      --replace "<drm_fourcc.h>" "<libdrm/drm_fourcc.h>"
+  '';
+
   # CMake is just used for finding doctest.
   dontUseCmakeConfigure = true;
```
that's how i did it. might not be the best way.

https://github.com/fmbearmf/nixpkgs/commit/6df6a8ef1472fff0612b194661edb078ad1e8ae7

feel free to steal any of my changes
