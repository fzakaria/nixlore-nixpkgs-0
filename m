From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stakk: init at 1.17.1
Date: Mon, 18 May 2026 04:12:56 +0000
Message-ID: <520225.rc3256302899@nixpkgs.nixlore.dev>
In-Reply-To: <520225.patch.c37a44015146@nixpkgs.nixlore.dev>
References: <520225@nixpkgs.nixlore.dev> <520225.patch.c37a44015146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520225#discussion_r3256302899
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stakk/package.nix b/pkgs/by-name/st/stakk/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "stakk";
> +  version = "1.14.0";
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-FTDxPMofplYfAlD7Dg8yKAwSdBd5EgRff5QZzVTIkbQ=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "glennib";
    repo = "stakk";
    tag = "v${finalAttrs.version}";
    hash = "sha256-cdzkQ+A6nFuz2XrMytz85hXClnt9MO53Q5HKJrEKm4c=";
  };
```

If `fetchFromGitHub` is preferred for rust packages rather than `fetchCrate`
