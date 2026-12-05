From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mingw-w64-13.0.0
Date: Sat, 05 Dec 2026 01:22:27 +0000
Message-ID: <493660.c7429213850@nixpkgs.nixlore.dev>
In-Reply-To: <493660@nixpkgs.nixlore.dev>
References: <493660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493660#issuecomment-7429213850
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to use x86_64-w64-mingw32-gcc within nixpkgs.

Found `windows.mingw_w64` need `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` and `--impure`, leads to same

```
       > See 'config.log' for more details
       > configure: error: ./configure failed for mingw-w64-crt
```

But confusingly, no idea how to see config.log

---

Although `windows.mingw_w64`  part is still fail to compile.

But I found the way how to use `x86_64-w64-mingw32-gcc`.

Use `pkgsCross.mingwW64.stdenv.cc` -L `pkgsCross.mingwW64.windows.pthreads`.

---

I try multiple nixpkgs version tarball, none of them can compile `windows.mingw_w64`.

https://search.nixos.org/packages should list `pkgsCross.mingwW64.stdenv.cc` `pkgsCross.mingwW64.windows.pthreads`, to avoid confusing.
