From: "joostn" <joostn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluida-lv2: new package (FluidSynth as an LV2 plugin)
Date: Wed, 17 Dec 2025 07:28:20 +0000
Message-ID: <457790.c3664035132@nixpkgs.nixlore.dev>
In-Reply-To: <457790@nixpkgs.nixlore.dev>
References: <457790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457790#issuecomment-3664035132
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Here's one way to test this:

```
export FLUIDA=$(nix-build -E 'with (import ./. {}); callPackage ./pkgs/by-name/fl/fluida-lv2/package.nix {}')
export LV2_PATH=$FLUIDA/lib/lv2
nix-shell -p jalv
GDK_BACKEND=x11 jalv.gtk3 https://github.com/brummer10/Fluida.lv2
```
