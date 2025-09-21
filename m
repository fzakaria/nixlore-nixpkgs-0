From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:16:43 +0000
Message-ID: <442066.rc2366272636@nixpkgs.nixlore.dev>
In-Reply-To: <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366272636
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -365,6 +378,35 @@ rec {
> [...]
> +    assert type == "alias";
> +    if release == null then
> +      self.${package}
> +    else if release != currentRelease then
> +      if package == null then
> +        abort "Throw for '${name}' was added in ${release}. The alias must now be removed."
> +      else
> +        abort "Warning for '${name}' was added in ${release}. The alias must now be converted to a throw."

Why? We know what the current release is and when the warning was added. We can automatically turn it into a throwing alias without making the release manager do busywork. Complete removal can’t be done in this way, of course, but the automatic transition from warning to throw is IMO one of the nicest advantages of a more structured alias system.

You can say that it causes issues if the `package = …;` stops working, but that’s okay; it’s not a big burden to just drop that line on such changes. I suppose the worry is that this offsets the removal period by one release cycle? But we could just say that things that immediately become `throw`s stay for two releases and things that point to packages are a warning for one cycle and `throw` for the second – that way it’s consistent and `package = …;` or not doesn’t affect the timing.
