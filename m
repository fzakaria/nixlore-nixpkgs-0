From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-desktop: init at unstable-2025-08-15
Date: Sat, 16 Aug 2025 13:33:57 +0000
Message-ID: <434069.rc2280434454@nixpkgs.nixlore.dev>
In-Reply-To: <434069.patch.eddddd63c9da@nixpkgs.nixlore.dev>
References: <434069@nixpkgs.nixlore.dev> <434069.patch.eddddd63c9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434069#discussion_r2280434454
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    repo = "twemoji";
> +    rev = "v14.0.2";
> +    hash = "sha256-YoOnZ5uVukzi/6bLi22Y8U5TpplPzB7ji42l+/ys5xI=";
> +  };
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "radicle-desktop";
> +  version = "unstable-2025-08-15";

Follow oficial package versioning

They keep track of main version on `crates/radicle-tauri/tauri.conf.json`
[v0.8.0](https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z4D5UCArafTzTQpDZNQRuqswh3ury/commits/aeb405aaf53b56a426ab8d68c7f89b8953683224)

Also, see official [PKGBUILD](https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z4D5UCArafTzTQpDZNQRuqswh3ury/tree/arch/radicle-desktop/PKGBUILD) to confirm it.

```suggestion
  version = "0.8.0";
```

---

> [!TIP] 
> When you have to use unstable versioning prefix the latest version if it exist, else a 0.
> and use the commit date
> [Versioning](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)

```suggestion
  version = "0.8.0-unstable-2025-08-15";
```
