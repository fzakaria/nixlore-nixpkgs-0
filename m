From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Tue, 05 Aug 2025 18:21:10 +0000
Message-ID: <431127.rc2255029447@nixpkgs.nixlore.dev>
In-Reply-To: <431127.rc2253725932@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.rc2253725932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2255029447
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dte";
> +  version = "1.11.1";
> +
> +  src = fetchFromGitLab {

Please don't use `finalAttrs.src`, as it's overridden a lot: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138982188

You can derive the changelog URL from `finalAttrs.version` though.

Edit: Oh I forgot this ^^. `src.tag` is of good use there.
