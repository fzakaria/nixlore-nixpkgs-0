From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svg-term: init at 2.1.1
Date: Sat, 08 Nov 2025 23:05:45 +0000
Message-ID: <452079.rc2507347768@nixpkgs.nixlore.dev>
In-Reply-To: <452079.patch.8e9939c0c779@nixpkgs.nixlore.dev>
References: <452079@nixpkgs.nixlore.dev> <452079.patch.8e9939c0c779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452079#discussion_r2507347768
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svg-term/package.nix b/pkgs/by-name/sv/svg-term/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "marionebl";
> +    repo = "svg-term-cli";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-sB4/SM48UmqaYKj6kzfjzITroL0l/QL4Gg5GSrQ+pdk=";
> +  };
> +
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = "${finalAttrs.src}/yarn.lock";

```suggestion
    inherit (finalAttrs) src;
```

Works the same and is a bit cleaner imo, feel free to ignore
