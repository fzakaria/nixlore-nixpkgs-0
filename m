From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sat, 25 Apr 2026 21:15:12 +0000
Message-ID: <506150.rc3142579187@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3114471096@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3114471096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3142579187
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      inherit (source) hash;
> +    };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D "$src" "$out"/bin/mpm

UPD: statistically speaking, [packages that `dontUnpack`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+binaryNativeCode+path%3A%2F%5Epkgs%5C%2Fby-name%5C%2F%2F+AND+dontUnpack&type=code) refer to `$src` **directly** during `installPhase`.

There's just no other way to locate the fetched binary when nothing is unpacked to the build directory?
