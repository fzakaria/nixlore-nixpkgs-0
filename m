From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:36:24 +0000
Message-ID: <478575.rc2678925178@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678726655@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678726655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678925178
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
> @@ -18,163 +18,176 @@
> [...]
> +
> +      meta = oldMeta // {
> +        mainProgram = finalAttrs.pname;
> +      };
> +    }
> +    // lib.optionalAttrs (!(oldMeta.license.free or true)) {
> +      preferLocalBuild = true;
> +    };

I'll try but I think I got infinite recursion before when doing this.
