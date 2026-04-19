From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbb-tui: init at 1.13.4
Date: Sun, 19 Apr 2026 22:45:40 +0000
Message-ID: <511553.rc3107628330@nixpkgs.nixlore.dev>
In-Reply-To: <511553.patch.b2e3d337fa70@nixpkgs.nixlore.dev>
References: <511553@nixpkgs.nixlore.dev> <511553.patch.b2e3d337fa70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511553#discussion_r3107628330
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbb-tui/package.nix b/pkgs/by-name/sb/sbb-tui/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "1.13.4";
> +  __structuredAttrs = true;
> +  src = fetchFromGitHub {
> +    owner = "Necrom4";
> +    repo = "sbb-tui";
> +    rev = "v${version}";
> +    sha256 = "sha256-JLjAhs5UbqgNYqpA3cDucrAS6ell+0JiDJNf7G33Nhs=";
> +  };

nit: using `finalAttrs` is generally preferred over `rec`:

```suggestion
buildGoModule (finalAttrs: {
  pname = "sbb-tui";
  version = "1.13.4";
  __structuredAttrs = true;
  src = fetchFromGitHub {
    owner = "Necrom4";
    repo = "sbb-tui";
    rev = "v${finalAttrs.version}";
    sha256 = "sha256-JLjAhs5UbqgNYqpA3cDucrAS6ell+0JiDJNf7G33Nhs=";
  };
```

(The `(` will need to be closed at the end of the file)
