From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypaint: fix startup with PyGObject >= 3.51
Date: Sun, 06 Dec 2026 23:43:01 +0000
Message-ID: <573723.c7467249757@nixpkgs.nixlore.dev>
In-Reply-To: <573723@nixpkgs.nixlore.dev>
References: <573723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573723#issuecomment-7467249757
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you are at it, could you also add the following to `postPatch` to fix build?

```shell
    # SWIG 4.5 no longer provides Python 2 compatibility macros.
    substituteInPlace lib/tiledsurface.hpp \
      --replace-fail PyString_FromString PyUnicode_FromString
```

#554403 mypaint/mypaint#1331 https://hydra.nixos.org/build/354549347
