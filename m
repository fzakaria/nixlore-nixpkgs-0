From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Wed, 06 Aug 2025 08:39:35 +0000
Message-ID: <431127.rc2256398149@nixpkgs.nixlore.dev>
In-Reply-To: <431127.rc2255033133@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.rc2255033133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2256398149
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

> If the upstream drops the `v` prefix for the release tag in the future, and I remove `v` from `src.tag`, it's easy to forget to do the same thing for `changelog` if I use `v${version}` in `changelog`.  If I refer `src.tag` in `changelog`, I don't have to worry about it.

Let's do that. I didn't leave a review on the changelog attribute because I thought it was fine.
