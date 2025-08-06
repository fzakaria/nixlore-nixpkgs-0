From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Wed, 06 Aug 2025 00:38:30 +0000
Message-ID: <431127.rc2255602293@nixpkgs.nixlore.dev>
In-Reply-To: <431127.rc2255033133@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.rc2255033133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2255602293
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

> Could you explain that again?

If the upstream drops the `v` prefix for the release tag in the future, and I remove `v` from `src.tag`, it's easy to forget to do the same thing for `changelog` if I use `v${version}` in `changelog`.  If I refer `src.tag` in `changelog`, I don't have to worry about it.

> It'll also break when src is overridden with something that doesn't use tag (fetchzip?) but it's probably never done and affects only metadata so it's fine.

I understand and am not disagreeing with you.  I just think there are pros and cons for either way of doing it.
