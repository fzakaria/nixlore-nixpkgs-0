From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic, xonotic-data: move to by-name
Date: Fri, 06 Nov 2026 12:47:33 +0000
Message-ID: <581698.rc4492553978@nixpkgs.nixlore.dev>
In-Reply-To: <581698@nixpkgs.nixlore.dev>
References: <581698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581698#discussion_r4492553978
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonotic-data/package.nix b/pkgs/by-name/xo/xonotic-data/package.nix
> @@ -0,0 +1,17 @@
> +{
> +  fetchzip,
> +  xonotic,
> +}:
> +
> +fetchzip {
> +  name = "xonotic-data";
> +  url = "https://dl.xonotic.org/xonotic-${xonotic.version}.zip";

This is might cause some headaches:
the `xonotic` package is updated, but a whole different derivation's hash depends on its version.
ATM the `name =` part is ignored, since you're setting both pname and version.
But luckily the actual name (pname+version) depends on the version, at least the hash mismatch is discovered when trying to build `xonotic`.

I recommend either just moving the data part back into the main `package.nix`, and exposing it as an attr.

Now, you could do that by putting it inside `passthru`, but you can't use `finalAttrs` with `runCommand`, so you would probably need to put it inside a the `let in` block first.

Other solution requires a rebuild with you could just put a nonpassthru `data` attrs, which gets converted to a bash variable. And you can use that from inside the `runCommand` command.

And then you could add an alias to `aliases.nix` that points `xonotic-data` to `xonotic.data`, to keep back-compat.
