From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Sat, 16 May 2026 13:18:19 +0000
Message-ID: <515775.rc3252849284@nixpkgs.nixlore.dev>
In-Reply-To: <515775.patch.25b07fdd8f48@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev> <515775.patch.25b07fdd8f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#discussion_r3252849284
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtmathematics/package.nix b/pkgs/by-name/gt/gtmathematics/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "GTE_VERSION_MAJOR" "${GTE_VERSION_MAJOR}")
> +    (lib.cmakeFeature "GTE_VERSION_MINOR" "${GTE_VERSION_MINOR}")
> +  ];

```suggestion
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "gtmathematics";
  version = "8.2";

  strictDeps = true;
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "davideberly";
    repo = "GeometricTools";
    tag = "GTE-version-${finalAttrs.version}";
    hash = "sha256-OmWcD3T9OoLd7WDyqCyCLl5TeNnLBm9xV7DJxnb4hJc=";
  };

  sourceRoot = "source/GTE/Mathematics";

  nativeBuildInputs = [
    cmake
  ];

  cmakeFlags = [
    (lib.cmakeFeature "GTE_VERSION_MAJOR" "${lib.major finalAttrs.version}")
    (lib.cmakeFeature "GTE_VERSION_MINOR" "${lib.minor finalAttrs.version}")
  ];
```
