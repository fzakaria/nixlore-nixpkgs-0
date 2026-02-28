From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-cli-zig: init at 0.3.5
Date: Sat, 28 Feb 2026 17:24:08 +0000
Message-ID: <493300.rc2867678976@nixpkgs.nixlore.dev>
In-Reply-To: <493300@nixpkgs.nixlore.dev>
References: <493300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493300#discussion_r2867678976
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fast-cli/package.nix b/pkgs/by-name/fa/fast-cli/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +          src
> +          pname
> +          version
> +          ;
> +        hash = "sha256-89ig8lO5Yb9qFlJ1yL3NDDfKeZDl/CeM6qFxT40eOf8=";
> +      }
> +    } $ZIG_GLOBAL_CACHE_DIR/p
> +  '';

We need to expose as an attribute so nix-update can see it

```suggestion
  zigDeps = zig.fetchDeps {
    inherit (finalAttrs) src pname version;
    hash = "sha256-89ig8lO5Yb9qFlJ1yL3NDDfKeZDl/CeM6qFxT40eOf8=";
  };

  nativeBuildInputs = [ zig.hook ];

  postConfigure = ''
    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
  '';
```
