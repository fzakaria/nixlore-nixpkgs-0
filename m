From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Sun, 06 Dec 2026 18:21:11 +0000
Message-ID: <432725.rc4818122891@nixpkgs.nixlore.dev>
In-Reply-To: <432725.rc4817937140@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.rc4817937140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4818122891
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +          let updated = (
> +            open --raw pkgs/by-name/gz/gz-tools/test.yml
> +            | str replace --all $old_version $new_version
> +          )
> +          $updated | save --force pkgs/by-name/gz/gz-tools/test.yml
> +        }
> +      }
> +    '';

Look, you wanted `test.yml` to be a separate file. So I made it one. That’s just how it is. Since `test.yml` also contains the version, I now need an update script that updates two files: the package declaration `package.nix` and `test.yml`. `substituteInPlace` is really just a fancy wrapper for string replacement—but those are just details; they don’t change how the script actually works.
