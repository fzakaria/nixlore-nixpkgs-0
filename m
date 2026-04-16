From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.libluv: 1.51.0-2 -> 1.52.1-0
Date: Thu, 16 Apr 2026 19:44:25 +0000
Message-ID: <500404.c4262928851@nixpkgs.nixlore.dev>
In-Reply-To: <500404@nixpkgs.nixlore.dev>
References: <500404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500404#issuecomment-4262928851
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 1ee4ac5c17c04abff6bd6774083fefe89d43a0cf broke `luajitPackages.luv` in `staging` and `staging-next` as:

```
$ nix build --no-link -f. luajitPackages.luv -L
...
luajit2.1-luv> CMake Error at CMakeLists.txt:68 (add_subdirectory):
luajit2.1-luv>   add_subdirectory given source "deps/libuv" which is not an existing
luajit2.1-luv>   directory.
luajit2.1-luv>
luajit2.1-luv>
luajit2.1-luv> CMake Error at CMakeLists.txt:73 (set_target_properties):
luajit2.1-luv>   set_target_properties Can not find target to add properties to: uv_a
```
