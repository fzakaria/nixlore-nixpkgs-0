From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fotowall: init at 1.1.0
Date: Tue, 30 Jun 2026 11:33:13 +0000
Message-ID: <537014.c4842903257@nixpkgs.nixlore.dev>
In-Reply-To: <537014@nixpkgs.nixlore.dev>
References: <537014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537014#issuecomment-4842903257
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arntanguy I tried building your package on `aarch64-darwin`, and got multiple compile errors like this:

```
       > In file included from /nix/var/nix/builds/nix-22927-2111672702/source/App/CanvasAppliance.cpp:20:
       > In file included from /nix/var/nix/builds/nix-22927-2111672702/source/Canvas/CanvasViewContent.h:18:
       > In file included from /nix/var/nix/builds/nix-22927-2111672702/source/Canvas/AbstractContent.h:18:
       > /nix/var/nix/builds/nix-22927-2111672702/source/3rdparty/enricomath.h:679:5: error: use of undeclared identifier 'sincos'; did you mean '__sincos'?
       >   679 |     sincos( roll / 2.0, &s_roll, &c_roll );
       >       |     ^~~~~~
       >       |     __sincos
       > /nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/math.h:658:29: note: '__sincos' declared here
       >   658 | __header_always_inline void __sincos(double __x, double *__sinp, double *__cosp) {
       >       |                             ^
```

Seems like your math library is not macOS-compatible. Feel free to leave the package as Linux-only for now though
