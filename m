From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.gc: cleanups
Date: Tue, 21 Oct 2025 15:25:26 +0000
Message-ID: <453642.rc2448761263@nixpkgs.nixlore.dev>
In-Reply-To: <453642.patch.707549ddbcd4@nixpkgs.nixlore.dev>
References: <453642@nixpkgs.nixlore.dev> <453642.patch.707549ddbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453642#discussion_r2448761263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -1,104 +1,99 @@
> [...]
> -
>  {
> +  imports = [
> +    (mkRenamedOptionModule [ "nix" "gc" "automatic" ] [ "nix" "gc" "enable" ])
> +  ];
> +
> +  options.nix.gc = {
> +    enable = mkEnableOption "Automatically run the garbage collector at a specific time.";

This will be prefixed fix `Whether to enable`

```suggestion
    enable = mkEnableOption "" // {
      description = "Whether to automatically run the garbage collector at a specific time.";
    };
```
