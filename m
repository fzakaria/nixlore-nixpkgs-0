From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Fri, 20 Feb 2026 00:29:22 +0000
Message-ID: <489388.rc2830795391@nixpkgs.nixlore.dev>
In-Reply-To: <489388.r3829196773@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev> <489388.r3829196773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#discussion_r2830795391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdarr-node/package.nix b/pkgs/by-name/td/tdarr-node/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +    # Copy Node contents (source is already unpacked)
> +    cp -r . $out/share/tdarr-node/
> +
> +    chmod +x $out/share/tdarr-node/Tdarr_Node
> +    # Tdarr_Node_Tray is not available on aarch64-linux
> +    if [ -f $out/share/tdarr-node/Tdarr_Node_Tray ]; then
> +      chmod +x $out/share/tdarr-node/Tdarr_Node_Tray
> +    fi

```suggestion
  '' + lib.optionalString (stdenv.hostPlatform.system != "aarch64-linux") ''
      chmod +x $out/share/tdarr-node/Tdarr_Node_Tray
  '' + ''
```
