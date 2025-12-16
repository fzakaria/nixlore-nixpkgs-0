From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Tue, 16 Dec 2025 02:50:10 +0000
Message-ID: <428206.rc2621561225@nixpkgs.nixlore.dev>
In-Reply-To: <428206.rc2621277083@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev> <428206.rc2621277083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2621561225
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-editor/package.nix b/pkgs/by-name/gr/graphite-editor/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +    description = "Node-based, non-destructive, procedural 2D vector & raster editor";
> +    homepage = "https://github.com/GraphiteEditor/Graphite";
> +
> +    # All of Graphite's code is licensed under Apache-2.0 license.
> +    #
> +    # However, this derivation also bundles the official branding which is owned by the Graphite project.
> +    # NixOS is permitted to redistribute full Graphite sources and binaries, including the official branding.
> +    license = lib.licenses.unfreeRedistributable;

Then just do, if you don't want your licence listed: 
```suggestion
    license = with lib.licenses [ 
    	unfreeRedistributable # NixOS is permitted to redistribute full Graphite official branding, see https://github.com/NixOS/nixpkgs/pull/428206#issuecomment-3652387992
    	asl20
    ];
```

Because this includes both licences apache 2.0 and the assets licenced. It will still require you to use unfree enable, but that is fine as to be expected. I removed the unless comments above because people looking at the dirvation would easily find out that it bundles the assets and it's licensed under apache 2.0 . The only comment left is the redistributable comment saying we have proof that you have said yes.
