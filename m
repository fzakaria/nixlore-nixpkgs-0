From: "tomrfitz" <tomrfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Tue, 17 Mar 2026 18:19:52 +0000
Message-ID: <499992.rc2948713213@nixpkgs.nixlore.dev>
In-Reply-To: <499992.rc2942162959@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev> <499992.rc2942162959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#discussion_r2948713213
X-GitHub-Login: tomrfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "anki-mac-helper";
> +  version = "0.1.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ankitects";
> +    repo = "anki";
> +    rev = "25.09.2";

0.1.0 was bumped to 0.1.1 on 2025-08-19 (https://github.com/ankitects/anki/commit/78a3b3ef7) and included in `anki` version 25.09.

I pinned to the `anki` release instead of a bare commit so that `anki-mac-helper` and `anki` resolve to the same `fetchFromGitHub` source. Then we're building from the same tree as `anki` and would always match the official release's state. 

I'm open to either solution. What I did treats it explicitly as a component of `anki`, and pinning to the bare commit makes it a discrete package.
