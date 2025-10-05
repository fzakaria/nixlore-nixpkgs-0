From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Sun, 05 Oct 2025 15:02:04 +0000
Message-ID: <444821.rc2404524652@nixpkgs.nixlore.dev>
In-Reply-To: <444821.patch.58d045414a13@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev> <444821.patch.58d045414a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#discussion_r2404524652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -0,0 +1,339 @@
> [...]
> +      inherit (meta)
> +        description
> +        longDescription
> +        homepage
> +        license
> +        maintainers
> +        ;
> +      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

```suggestion
    meta = meta // {
      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
This avoids forgetting inheriting anything.
