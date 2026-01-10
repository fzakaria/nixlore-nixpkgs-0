From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 21:01:59 +0000
Message-ID: <478575.rc2678981514@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678726655@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678726655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678981514
X-GitHub-Login: MattSturgeon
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

It would be inf-rec if the attr itself was optional (either `optionalAttrs` or `${if ... "preferLocalBuild" else null}` attrname), since which attrnames are in an attrset is strict.

But if we always define `preferLocalBuild` as either true or false, then its recursive but not infinitely.
