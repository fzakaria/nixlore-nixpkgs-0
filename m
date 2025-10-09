From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: init at 0.0.156
Date: Thu, 09 Oct 2025 06:52:12 +0000
Message-ID: <446292.rc2415740239@nixpkgs.nixlore.dev>
In-Reply-To: <446292.patch.697e7ab15444@nixpkgs.nixlore.dev>
References: <446292@nixpkgs.nixlore.dev> <446292.patch.697e7ab15444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446292#discussion_r2415740239
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    changelog = "https://github.com/rvben/rumdl/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      kachick
> +    ];
> +    mainProgram = "rumdl";
> +    platforms = with lib.platforms; unix ++ windows;
> +    broken = stdenv.hostPlatform.isDarwin; # LSP tests fail in checkPhase

```suggestion
```

It appears to be fixed when adding `__darwinAllowLocalNetworking = true;`
