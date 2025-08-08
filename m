From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Fri, 08 Aug 2025 15:25:29 +0000
Message-ID: <431307.c3168300977@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3168300977
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point I am doubtful about the Darwin support for the package altogether. Trying to build it by temporarily allowing unsupported systems revealed two more issues:
1. [`valgrind` is marked as  broken on Darwin ](https://github.com/NixOS/nixpkgs/blob/c2ae88e026f9525daf89587f3cbee584b92b6134/pkgs/by-name/va/valgrind/package.nix#L116C1-L122C5)
2. Even when likewise temporarily allowing for broken packages, `kdePackages.wayland` fails to build, throwing this error:
```
../src/wayland-client.c:2006:9: error: call to undeclared function 'ppoll'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 2006 |                 ret = ppoll(pfd, 1, remaining_timeout, NULL);
      |                       ^
../src/wayland-client.c:2006:9: note: did you mean 'poll'?
/nix/store/hjmg118wbm4fkdinkxvvvd9y6m2rbf5a-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/poll.h:113:12: note: 'poll' declared here
  113 | extern int poll(struct pollfd *, nfds_t, int) __DARWIN_ALIAS_C(poll);
      |            ^
1 error generated.
```
Thus having `kguiaddons` and `flameshot` fail to build as well. Having checked the [man poll(2) page](https://man7.org/linux/man-pages/man2/ppoll.2.html), the used standard is specific to Linux. Not to say that it is unsolvable, but being mainly on Linux, I frankly have little idea of how to approach this problem elegantly. Therefore, I would like to ask if it is reasonable to instead remove Darwin from the list of supported platforms by this package.
