From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Wed, 19 Aug 2026 05:36:27 +0000
Message-ID: <547258.rc3810320358@nixpkgs.nixlore.dev>
In-Reply-To: <547258.patch.b0d904be601a@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev> <547258.patch.b0d904be601a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#discussion_r3810320358
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update-shell.nix b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update-shell.nix
> @@ -5,16 +5,18 @@
> [...]
>    );
>  in
>  
>  mkShell {
>    packages = [
>      nurl
> -    pythonWithPackages
> +    python3

**chore (non-blocking):** `requests` is orphaned now

Good that it is gone from this shell. Its sibling survived though: `utils/updater.nix:30` still lists `python3Packages.requests` in `pythonPath`, and this PR deletes the last thing that imported it. Worth removing in the same change.
