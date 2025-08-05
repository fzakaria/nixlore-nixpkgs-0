From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Tue, 05 Aug 2025 22:44:11 +0000
Message-ID: <431127.rc2255483564@nixpkgs.nixlore.dev>
In-Reply-To: <431127.rc2255033133@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.rc2255033133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2255483564
X-GitHub-Login: yzhou216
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

Interesting.  Are we discouraging the use of `finalAttrs` for right now?

I personally prefer `src.tag` over `version` because the upstream tag prefix may change in the future, and it's much easier to maintain to have it that way.
