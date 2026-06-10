From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Wed, 10 Jun 2026 16:43:18 +0000
Message-ID: <529920.rc3389972249@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3383168421@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3383168421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3389972249
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,74 @@
> [...]
> +          let
> +            versionFlag = "${src.githubBase}/${src.owner}/${src.repo}/version";
> +          in
> +          [
> +            "-s"
> +            "-w"
> +            "-X ${versionFlag}.Version=${finalAttrs.version}"
> +            "-X ${versionFlag}.VersionPrerelease="

Yes, Packer is quite opinionated. It expects plugins to define those two variables, and `VersionPrerelease` must be set to an empty value for Packer to load the plugin. I'm not entirely sure what the use case is for setting the prerelease version to something other than empty.
