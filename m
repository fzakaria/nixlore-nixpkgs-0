From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: many apps fail on a new Wine prefix as it can no longer initialise OpenGL
Date: Mon, 02 Nov 2026 15:35:35 +0000
Message-ID: <578819.c6581189660@nixpkgs.nixlore.dev>
In-Reply-To: <578819@nixpkgs.nixlore.dev>
References: <578819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578819#issuecomment-6581189660
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the additional details. I think your Mesa source bisect may not be conclusive because you were building older Mesa commits using the newer Nixpkgs package recipe. Changes in the build configuration, patches or dependencies could make even an otherwise working upstream Mesa revision fail.

I compared the Nixpkgs changes between `b2433d2` and `fec112a`. The Mesa package itself only changes its version and source hash, with no apparent recipe changes. This makes an upstream Mesa regression plausible, although other changes in the overall package environment may still matter.

I also compared the `LD_DEBUG=libs` logs. Wine loads the expected Mesa EGL vendor library in both cases, so this doesn't look like a library search path issue.

One useful next step would be to check the EGL client extensions and native OpenGL initialization on both versions:

**1. EGL client extensions**
```bash
eglinfo -c
```
In particular, does `EGL_KHR_client_get_all_proc_addresses` appear in both versions?

**2. Native EGL/GLX initialization**
```bash
eglinfo -B
glxinfo -B
```

Wine checks `EGL_KHR_client_get_all_proc_addresses` through `eglQueryString(EGL_NO_DISPLAY, EGL_EXTENSIONS)` before creating an EGL display. Comparing these results should help narrow down whether the regression is in Mesa's EGL client extension handling or somewhere else in the graphics stack.
