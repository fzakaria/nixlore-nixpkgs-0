From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 21:09:25 +0000
Message-ID: <497465.rc3082533523@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3082533523
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,255 @@
> [...]
> +      }
> +
> +      for packageJson in \
> +        apps/{desktop,server,web}/package.json \
> +        packages/contracts/package.json
> +      do
> +        replacePackageVersion "$packageJson"
> +      done

Consider moving this block to a variable, so you don't have to repeat it twice. I don't know if that would be more readable though
