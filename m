From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 05 Apr 2026 20:40:33 +0000
Message-ID: <506150.rc3037329739@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3037329739
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      hash = platformInfo.hash;
> +    };
> +
> +    dontUnpack = true;
> +
> +    installPhase = ''
> +      runHook preInstall
> +      install -D $src "$out/bin/mpm"

```suggestion
      install -D $src "$out"/bin/mpm
```

Only quote the variables you want to expand.  Quoting the whole thing like that in Bash defeats the purpose of quoting.
