From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 24 Apr 2026 15:04:14 +0000
Message-ID: <506150.rc3138563985@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3114471096@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3114471096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3138563985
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

My catious guess is that this might have something to do with the pattern when people set `.` as `sourceRoot`?

Isn't this considered an anti-pattern and discouraged these days?
