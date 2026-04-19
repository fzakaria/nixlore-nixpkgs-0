From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxicloud: init at 0.5.5
Date: Sun, 19 Apr 2026 19:10:31 +0000
Message-ID: <511236.rc3107356390@nixpkgs.nixlore.dev>
In-Reply-To: <511236.patch.2a56352698e5@nixpkgs.nixlore.dev>
References: <511236@nixpkgs.nixlore.dev> <511236.patch.2a56352698e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511236#discussion_r3107356390
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxicloud/package.nix b/pkgs/by-name/ox/oxicloud/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cargoHash = "sha256-4KfrKL2AKkTt3cOXdl9Xr2qed+qy8WSWuqYfN8WJ0bQ=";
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +  ];
> +  buildInputs = [ openssl ];
> +

Currently, the result also includes their internal `generate-openapi` binary, this should remove it

```suggestion

  cargoBuildFlags = [ "--bin=oxicloud" ];
```
