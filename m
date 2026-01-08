From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 08 Jan 2026 16:16:26 +0000
Message-ID: <451424.rc2672998870@nixpkgs.nixlore.dev>
In-Reply-To: <451424.rc2632698959@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev> <451424.rc2632698959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#discussion_r2672998870
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -0,0 +1,47 @@
> [...]
> +          [
> +            {
> +              name = lib.showAttrPath path;
> +              value = {
> +                ${if value ? "meta" then "meta" else null} = value.meta;
> +                ${if value ? "name" then "name" else null} = value.name;
> +                ${if value ? "outputName" then "outputName" else null} = value.outputName;
> +                ${if value ? "outputs" then "outputs" else null} = value.outputs;

> Now, I wonder... do we actually need `outputs` in this list?

Yes, gets used by `search.nixos.org` to display the outputs.

> (I guess that means it should stay the same as before...)

Switch it to using the previous format, this probably increases the eval time.
