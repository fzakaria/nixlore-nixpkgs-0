From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: do not put both static and shared libdir in `zlib.pc`
Date: Fri, 16 Oct 2026 07:57:17 +0000
Message-ID: <574432.c6210852146@nixpkgs.nixlore.dev>
In-Reply-To: <574432@nixpkgs.nixlore.dev>
References: <574432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574432#issuecomment-6210852146
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well it all works well when `*.a` and `*.so` are put into the same path. That's normal for almost all distros...

IIUC that's why upstream is not interested in changing things. The thing for Nix though is that the static output store path ends up in the LD flags, which end up in e.g. `$(nix-build -A nodejs-slim)/include/node/config.gypi`, so the static output would be detected as a requisite of nodejs-slim. Currently `nodejs.nix` overrides the pkg-config value to avoid that, but I'm trying to clean that up in https://github.com/NixOS/nixpkgs/pull/574436.
