From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacsPackages.ghostel
Date: Sun, 03 May 2026 03:08:00 +0000
Message-ID: <515993.c4365272668@nixpkgs.nixlore.dev>
In-Reply-To: <515993@nixpkgs.nixlore.dev>
References: <515993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515993#issuecomment-4365272668
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rohan Datar ***@***.***> writes:

> Hydra doesn’t try to build the package.

Yes, all emacs packages are skipped on hydra.

> The main ghostty package is marked as broken on darwin (#369788), perhaps this is related?

Yes and No.
The commit of ghostty depended by ghostel is different from the ghostty
package in nixpkgs, which is newer than the ghostty in most cases.
But the build failure may be same.

> /nix/store/vfmyvacjf48g9pzqdffhgiffb57khxfv-zig-0.15.2/lib/zig/std/zig/LibCInstallation.zig:172:13: 0x100354403 in findNative (build)
>             return error.DarwinSdkNotFound;
>             ^
> /nix/var/nix/builds/nix-38748-1142278769/tmp.hss3Caue8Z/p/ghostty-1.3.2-dev-5UdBCzaaBwVjJOr-ltYINjybeEOAmLAauH5oq8-cdNGN/pkg/apple-sdk/build.zig:47:22: 0x100353a6f in addPaths (build)
>         const libc = try std.zig.LibCInstallation.findNative(.{

Explictly, it failed when finding apple sdk.
It is really hard to fix in ghostel building because ghostty is fetched
from upstream directly by zig instead of nix.
In addition, the issue may be caused by two possible reasons:
- zig build system in nixpkgs doesn't handle apple sdk correctly.
- ghostty's build script searches apple sdk in a non-generic method that
  nixpkgs cannot process it correctly.
