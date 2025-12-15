From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.krohnkite: moved to codeberg.org
Date: Mon, 15 Dec 2025 13:19:17 +0000
Message-ID: <471015.r3578157568@nixpkgs.nixlore.dev>
In-Reply-To: <471015@nixpkgs.nixlore.dev>
References: <471015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471015#pullrequestreview-3578157568
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I assume you're also looking into the build failure? https://logs.ofborg.org/?key=nixos/nixpkgs.471015&attempt_id=345148c1-f10f-49e3-a774-cc0481320c0d

```
       >   adding: pkg/contents/code/main.js (stored 0%)
       >   adding: pkg/contents/code/script.js (deflated 84%)
       >   adding: pkg/metadata.json (deflated 45%)
       > Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
       > Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
       > kf.package: Invalid metadata for package structure "KWin/Script"
       > kf.package: Invalid metadata for package structure "KWin/Script"
       > Package type "KWin/Script" not found
       > kf.package: Invalid metadata for package structure "KWin/Script"
       > Error: Installation of /build/source/krohnkite.kwinscript failed: Could not load package structure KWin/Script
       For full logs, run:
         nix log /nix/store/99s82zigwdgv6z2hs6gl3alwdz3m1arg-krohnkite-0.9.9.2.drv
```

Looks like the kwin dependency should be needed after all?
