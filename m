From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymap-drawer: init tests
Date: Sat, 18 Oct 2025 21:34:22 +0000
Message-ID: <452948.rc2442609399@nixpkgs.nixlore.dev>
In-Reply-To: <452948.rc2442595144@nixpkgs.nixlore.dev>
References: <452948@nixpkgs.nixlore.dev> <452948.rc2442595144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452948#discussion_r2442609399
X-GitHub-Login: MattSturgeon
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

I can see where you're coming from.

Ironically, I tend to write "redirect to stderr" this way because I find it _more_ readable! My logic is that it's easily noticed when it prefixes the command, while it is easy to miss when at the end of a long line.

As for consistency, I found 34 matches grepping for `^ *>&2` treewide. I think I actually learnt this pattern _from_ nixpkgs 😅 

I was hoping something like `pkgs/stdenv/generic/setup.sh` may have a "writeErr"-style function that could be used for even better readability, but it doesn't look like it.
