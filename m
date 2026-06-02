From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fixup cmake so it can properly find lib outputs
Date: Tue, 02 Jun 2026 09:26:35 +0000
Message-ID: <513315.c4600998890@nixpkgs.nixlore.dev>
In-Reply-To: <513315@nixpkgs.nixlore.dev>
References: <513315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513315#issuecomment-4600998890
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guess nobody likes looking at cmake, and I don't blame them. Oh well, I'm a cmake guy, I'll take a look.

Looking at the [upstream files](https://github.com/GNOME/libxslt/blob/v1.1.45/libxslt-config.cmake.cmake.in#L16-L19), they've made a pretty textbook violation of cmake packaging (treating install dirs as always relative to an install prefix, when cmake documentation explains that they may be absolute paths), as described quite well by [jtojnar's cmake-snips](https://github.com/jtojnar/cmake-snips).

If we were using the cmake build, we could do something like this, and I think it would work. I think switching the entire build system over is probably out of scope.

```diff
-set(LIBXSLT_INCLUDE_DIR "${PACKAGE_PREFIX_DIR}/@CMAKE_INSTALL_INCLUDEDIR@")
+set(LIBXSLT_INCLUDE_DIR "@CMAKE_INSTALL_FULL_INCLUDEDIR@")
```

Unfortunately it looks like we're on the old autotools build, and I'm not really sure how that's installing the cmake package config files. I don't know a quick fix for the autotools equivalent of this file, since those GNUInstallDirs vars probably aren't available. So I think modifying the resulting file in-place as you're doing is probably the simplest solution. I can see that your modified paths are correct, so I'll approve as-is.
