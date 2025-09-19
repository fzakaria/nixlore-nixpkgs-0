From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Fri, 19 Sep 2025 12:48:21 +0000
Message-ID: <443520.rc2362779393@nixpkgs.nixlore.dev>
In-Reply-To: <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2362779393
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800-firmware/package.nix b/pkgs/by-name/ai/aic8800-firmware/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "radxa-pkg";
> +    repo = "aic8800";
> +    tag = finalAttrs.version;
> +    hash = "sha256-ol3FwwzUS3x8YQp8xYZJHqQO8nPmZmJN/TjmqcA9G6g=";
> +  };
> +
> +  doBuild = false;

This is wrong.

```suggestion
  dontBuild = true;
```

And then you don't need to override buildPhase.
