From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Tue, 09 Jun 2026 19:07:17 +0000
Message-ID: <529920.rc3383168421@nixpkgs.nixlore.dev>
In-Reply-To: <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3383168421
X-GitHub-Login: RossSmyth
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

Are all packer plugins guaranteed to have this variables? AFAIK Go will error if they are not in the module.
