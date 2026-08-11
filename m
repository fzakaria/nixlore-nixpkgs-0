From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmatrix: init at 0.3.3
Date: Tue, 11 Aug 2026 22:54:09 +0000
Message-ID: <550652.rc3762314253@nixpkgs.nixlore.dev>
In-Reply-To: <550652.patch.0cc8218d8ff2@nixpkgs.nixlore.dev>
References: <550652@nixpkgs.nixlore.dev> <550652.patch.0cc8218d8ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550652#discussion_r3762314253
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmatrix/package.nix b/pkgs/by-name/rm/rmatrix/package.nix

```suggestion
  lib,
  versionCheckHook,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "rmatrix";
  version = "0.3.3";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "Tripstack-Corp";
    repo = "rmatrix";
    tag = "v${finalAttrs.version}";
    hash = "sha256-sViNj7paMY/3x9u6dKHKf+XQRgv+EYsYsooZSTAwrA4=";
  };

  cargoHash = "sha256-em16fNb4BZeTsZuaT5Bu/u2cc75iSjOcSDYU0qazefM=";

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  
```
