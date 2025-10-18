From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 20:45:32 +0000
Message-ID: <452948.rc2442595144@nixpkgs.nixlore.dev>
In-Reply-To: <452948.patch.549d1e89252b@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.patch.549d1e89252b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442595144
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/tests/default.nix b/pkgs/development/python-modules/keymap-drawer/tests/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  };
> +in
> +{
> +  dump-config = runKeymapDrawer "dump-config" ''
> +    keymap dump-config --output "$out"
> +
> +    if [ ! -s "$out" ]; then
> +      >&2 echo 'Expected `dump-config` to have content.'

The redirection-before-command syntax (>&2 echo) is valid but uncommon.
For readability and consistency, consider moving the redirection to the end.
