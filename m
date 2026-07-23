From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonshine: init at 0.13.5
Date: Thu, 23 Jul 2026 21:10:04 +0000
Message-ID: <544596.rc3641409033@nixpkgs.nixlore.dev>
In-Reply-To: <544596.rc3638675369@nixpkgs.nixlore.dev>
References: <544596@nixpkgs.nixlore.dev> <544596.rc3638675369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544596#discussion_r3641409033
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  versionCheckHook,
> +  vulkan-loader,
> +  wayland,
> +}:
> +
> +let
> +  # Fetch the C++ sources of inputtino explicitly since the inputtino-sys crate requires them to be present.
> +  # Revision matches Cargo.lock

Yeah, could be over-automating for sure. It's just nice not having to worry about if the bot fails for each release. An update script would probably be pretty in-depth. You can see an example of one I maintain for `openrct2` [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/op/openrct2/update.sh). It looks at an assets.json that upstream provides for external repos. Since `inputtino` doesn't update often, it's probably not a big deal and not worth the effort.
