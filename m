From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Tue, 05 Aug 2025 22:52:37 +0000
Message-ID: <431127.rc2255493667@nixpkgs.nixlore.dev>
In-Reply-To: <431127.rc2255033133@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.rc2255033133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2255493667
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dte";
> +  version = "1.11.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "craigbarnes";
> +    repo = "dte";
> +    tag = "v${finalAttrs.version}";

> Interesting. Are we discouraging the use of `finalAttrs` for right now?

There's no consensus on that but it for sure adds trouble to overrides.

> I personally prefer `src.tag` over `version` because the upstream tag prefix may change in the future, and it's much easier to maintain to have it that way.

Could you explain that again? There's also only one use of `src.tag`, in `changelog`. It'll also break when `src` is overridden with something that doesn't use `tag` (`fetchzip`?) but it's probably never done and affects only metadata so it's fine.
