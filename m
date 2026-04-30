From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Thu, 30 Apr 2026 07:23:57 +0000
Message-ID: <514826.rc3166276849@nixpkgs.nixlore.dev>
In-Reply-To: <514826.patch.c4b0fa64b33a@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.patch.c4b0fa64b33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3166276849
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,97 +1,210 @@
> [...]
>      '';
>      homepage = "https://github.com/douzebis/yb";
>      changelog = "https://github.com/douzebis/yb/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ douzebis ];
>      mainProgram = "yb";
>      platforms = lib.platforms.linux;
> +    badPlatforms = lib.platforms.darwin;

```suggestion
    badPlatforms = [
      # <comment explaining why it's not available on darwin>
      lib.systems.inspect.patterns.isDarwin
    ];
```
