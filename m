From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arma3-unix-launcher: 420 -> 461, modernize
Date: Tue, 08 Dec 2026 15:07:48 +0000
Message-ID: <599093.rc4842860257@nixpkgs.nixlore.dev>
In-Reply-To: <599093.patch.27134f7aa753@nixpkgs.nixlore.dev>
References: <599093@nixpkgs.nixlore.dev> <599093.patch.27134f7aa753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599093#discussion_r4842860257
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
> @@ -1,86 +1,122 @@
> [...]
> -      doctest_src = null;
> -      trompeloeil_src = null;
> -    })
> -
>      # use steam-run when running the game directly
>      (replaceVars ./steam-run.patch {
>        steamRun = lib.getExe steam-run;
>      })

It may be better to make an FHS env only containing necessary libraries because steam-run probably is more than enough. However I know figuring out the exact list of libraries may be a lot of work, so feel free to keep it as is now.
