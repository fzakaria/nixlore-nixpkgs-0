From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimdoc-language-server: init at 0.1.2
Date: Sun, 22 Mar 2026 18:47:25 +0000
Message-ID: <502264.rc2971910585@nixpkgs.nixlore.dev>
In-Reply-To: <502264.patch.ef68c92298e7@nixpkgs.nixlore.dev>
References: <502264@nixpkgs.nixlore.dev> <502264.patch.ef68c92298e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502264#discussion_r2971910585
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimdoc-language-server/package.nix b/pkgs/by-name/vi/vimdoc-language-server/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "barrettruth";
> +    repo = "vimdoc-language-server";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-gN1xbpMhQgVLNeLJRpWt1XCCGmwc0NIwhwaotx1K37U=";
> +  };
> +
> +  cargoHash = "sha256-oiqmRXfSjZLRGDnPf8o/Or1CnTltvSx9o3GKcNcUi4M=";

Add `versionCheckHook`. Although when I build the derivation and run `vimdoc-language-server --version` I get `0.0.2` as output. Since you are the author of the package maybe you could fix this in your project, and then amend this commit with a newer release?

```suggestion
  fetchFromGitHub,
  versionCheckHook,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "vimdoc-language-server";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "barrettruth";
    repo = "vimdoc-language-server";
    tag = "v${finalAttrs.version}";
    hash = "sha256-gN1xbpMhQgVLNeLJRpWt1XCCGmwc0NIwhwaotx1K37U=";
  };
  
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  cargoHash = "sha256-oiqmRXfSjZLRGDnPf8o/Or1CnTltvSx9o3GKcNcUi4M=";
```
