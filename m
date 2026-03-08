From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Sun, 08 Mar 2026 13:04:22 +0000
Message-ID: <497817.rc2901803736@nixpkgs.nixlore.dev>
In-Reply-To: <497817.patch.5517af77e556@nixpkgs.nixlore.dev>
References: <497817@nixpkgs.nixlore.dev> <497817.patch.5517af77e556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817#discussion_r2901803736
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
> @@ -55,10 +55,13 @@ buildBazelPackage {
> [...]
>  
>    fetchAttrs = {
> +    preInstall = ''
> +      rm -rf $bazelOut/external/rules_shell~~sh_configure~local_config_shell
> +    '';
>      hash =
>        {
>          aarch64-linux = "sha256-SUURIZF3mlFRFKpxdHrgYAbJQ4rkkzCeqcC/1vxmreo=";

```suggestion
        aarch64-linux = "sha256-KsXrwRIiCft/WaT0uj28gOj5ahhTKxcaiosbY7Mo3JY=";
```
