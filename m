From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filera: init at 0.4.6
Date: Mon, 10 Nov 2025 05:07:02 +0000
Message-ID: <458290.rc2508728194@nixpkgs.nixlore.dev>
In-Reply-To: <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
References: <458290@nixpkgs.nixlore.dev> <458290.patch.200f9c50d3e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458290#discussion_r2508728194
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filera/package.nix b/pkgs/by-name/fi/filera/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    hash = "sha256-T55F8R+WH38Q4lMPTakR4m7A9ELiJaIPTT4BR3p62cA=";
> +  };
> +
> +  cargoHash = "sha256-7dQt1VEJC9Ia9FnL9wFsIqnqoUeaq8E3DayF9lG9kd8=";
> +
> +  npmDeps = fetchNpmDeps {
> +    name = "${pname}-${version}-npm-deps";
> +    inherit src;

```suggestion
    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
    inherit (finalAttrs) src;
```
