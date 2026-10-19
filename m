From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wannier90: 3.1.0 -> 4.0.3 and quantum-espresso: 7.5 -> 7.6
Date: Mon, 19 Oct 2026 14:23:53 +0000
Message-ID: <576015.rc4314968603@nixpkgs.nixlore.dev>
In-Reply-To: <576015.r5572979986@nixpkgs.nixlore.dev>
References: <576015@nixpkgs.nixlore.dev> <576015.r5572979986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576015#discussion_r4314968603
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wannier90/pkgConfig.patch b/pkgs/by-name/wa/wannier90/pkgConfig.patch

Both CMake and pkgconfig generates broken paths? Please add a comment in the `patches` entry to explain what this patch does.

Usually I would only set 
```
+libdir=@CMAKE_INSTALL_LIBDIR@
+includedir=@CMAKE_INSTALL_INCLUDEDIR@
+moduledir=@CMAKE_INSTALL_MODULEDIR@/Wannier90
```
and reference pkg-config again, but I'm not sure whether I understand the full intent of the patch fully.
