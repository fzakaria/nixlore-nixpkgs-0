From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 18:32:59 +0000
Message-ID: <558890.rc3917395521@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917395521
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
> @@ -1,48 +1,94 @@
> [...]
> -        "--version-regex=^v([\\d.]+)$"
> -      ];
> -    };
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (nix-update-script {
> +        extraArgs = [
> +          "--use-github-releases"
> +          "--version-regex=^v([\\d.]+)$"

If we rename it to `typescript_7`, please consider this here as well. These restrictions will help us when we consider adding the next 8.x.

```suggestion
          "--version-regex=^v(7\\.[\\d.]+)$"
```
