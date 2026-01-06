From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: Support setting custom media sub directories
Date: Tue, 06 Jan 2026 12:49:28 +0000
Message-ID: <477135.rc2664823329@nixpkgs.nixlore.dev>
In-Reply-To: <477135.patch.3dde085a74fc@nixpkgs.nixlore.dev>
References: <477135@nixpkgs.nixlore.dev> <477135.patch.3dde085a74fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477135#discussion_r2664823329
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -76,9 +76,44 @@ in
> [...]
> -      description = "Directory used to store media files. If it is not the default, the directory has to be created manually such that the immich user is able to read and write to it.";
> +      type = types.coercedTo types.path (path: { inherit path; }) (
> +        types.submodule {
> +          options = {
> +            path = mkOption {
> +              type = types.path;
> +              default = "/var/lib/immich";
> +              description = "Directory used to store media files. If it is not the default, the directory has to be created manually such that the immich user is able to read and write to it.";

Use multi line for this would look better:


```suggestion
              description = ''
                Directory used to store media files. If it is not the default,
                the directory has to be created manually such that the
                immich user is able to read and write to it.
              '';
```
