From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages may fail to compile with GCC 15
Date: Sun, 11 Jan 2026 17:58:56 +0000
Message-ID: <475479.c3735198715@nixpkgs.nixlore.dev>
In-Reply-To: <475479@nixpkgs.nixlore.dev>
References: <475479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475479#issuecomment-3735198715
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `qtwebengine` is also broken, which affects `teamspeak3` and according to #475938, `stremio` as well.

---

**EDIT:** Similar to the fix for `mosml`, I tried to change the C++ version using an overlay, but unfortunately that didn't work and I don't know a solution for `qtwebengine`.
```Nix
(final: prev: {
  qt5 = prev.qt5.overrideScope (
    (qt5final: qt5prev: {
      qtwebengine = qt5prev.qtwebengine.overrideAttrs (oldAttrs: {
        env = oldAttrs.env // {
          NIX_CFLAGS_COMPILE = (oldAttrs.env.NIX_CFLAGS_COMPILE or "") + " -fpermissive -std=gnu++17";
        };
      });
    })
  );
})
```
