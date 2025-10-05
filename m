From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sqm: Add smart queue management scripts
Date: Sun, 05 Oct 2025 12:41:12 +0000
Message-ID: <438127.rc2404466245@nixpkgs.nixlore.dev>
In-Reply-To: <438127.patch.012c5ad0e6ed@nixpkgs.nixlore.dev>
References: <438127@nixpkgs.nixlore.dev> <438127.patch.012c5ad0e6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438127#discussion_r2404466245
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqm-scripts/package.nix b/pkgs/by-name/sq/sqm-scripts/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    DESTDIR=$out PREFIX= make -e install
> +  '';
> +  meta = {
> +    description = "sqm-scripts uses the Linux qdisc mechanism to configure traffic shaping and scheduling";
> +    homepage = "https://github.com/tohojo/sqm-scripts";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [ lib.maintainers.clarkadamp ];
> +  };

There's some guidelines around how the `description` should look like: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

```suggestion
  meta = {
    description = "Set of scripts using the Linux qdisc mechanism to configure traffic shaping and scheduling";
    homepage = "https://github.com/tohojo/sqm-scripts";
    changelog = "https://github.com/tohojo/sqm-scripts/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.gpl2Plus;
    maintainers = [ lib.maintainers.clarkadamp ];
    platforms = lib.platforms.linux;
  };
```
