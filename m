From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Mon, 02 Feb 2026 21:51:05 +0000
Message-ID: <444217.rc2756227797@nixpkgs.nixlore.dev>
In-Reply-To: <444217.rc2756148069@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.rc2756148069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2756227797
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +
> +  patches = [
> +    # specify what files should be installed in package.json (https://github.com/unageek/graphest/pull/1000)
> +    (fetchpatch {
> +      name = "npm-files";
> +      url = "https://github.com/unageek/graphest/commit/1d1b8ee610a55bf9465a630499c6b0f6e9a66689.patch";
> +      hash = "sha256-5PU9iPy6gfesl40piRTw9+QMNf4GSGASYs8ZTLedS7o=";
> +    })

> Or maybe I use a `jq` command to modify `package.json` instead of using a patch? This may be more robust against upstream changes.

I think it is prone to silent errors and hard to debug issues. This kind of patch should be pretty easy to maintain IMO - it is just a single line addition and I'm optimistic this file and the surrounding lines won't change a lot.

BTW on a 2nd thought, you don't have to vendor that patch - GitHub will keep that URL for ever. Please do explain though why the patch wasn't accepted.
