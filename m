From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Wed, 10 Jun 2026 20:13:04 +0000
Message-ID: <529920.rc3391226378@nixpkgs.nixlore.dev>
In-Reply-To: <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.patch.cd4f09c07965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3391226378
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,87 @@
> [...]
> +        prevAttrs.postFixup or ''
> +          mv "$out/bin/${src.repo}" "$out/bin/${binName}"
> +          sha256sum "$out/bin/${binName}" | cut -d' ' -f1 > "$out/bin/${binName}_SHA256SUM"
> +        '';
> +
> +      passthru = {
> +        mainProgram = binName;
> +        pluginPath = "${src.githubBase}/${src.owner}/${lib.removePrefix "packer-plugin-" src.repo}/${binName}";

Oh, I'm dumb. My fault. 
```suggestion
      meta.mainProgram = binName;
      passthru = {
        pluginPath = "${src.githubBase}/${src.owner}/${lib.removePrefix "packer-plugin-" src.repo}/${binName}";
```
