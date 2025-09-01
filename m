From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Mon, 01 Sep 2025 16:10:55 +0000
Message-ID: <436779.rc2314299893@nixpkgs.nixlore.dev>
In-Reply-To: <436779.rc2314243701@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev> <436779.rc2314243701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#discussion_r2314299893
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/meta-fetch/default.nix b/pkgs/build-support/coq/meta-fetch/default.nix
> @@ -57,7 +58,7 @@ let
>                };
>              }
>              {
> -              cond = args ? sha256;
> +              cond = args ? hash; # simulate old behavior, will always short-circuit here

> This does not simulate the old behavior: as you wrote, the condition is always true. I fear that you are changing the behavior, which is not the purpose of this PR.

figured it out, its not this line that caused the issue, its down in the very last `switch` and there are couple more branches i forgot to replace `sha256` with `hash` 🤣 my bad
