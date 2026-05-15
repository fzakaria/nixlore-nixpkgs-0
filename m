From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motus: init at 0.4.0
Date: Fri, 15 May 2026 07:51:11 +0000
Message-ID: <516408.rc3246714661@nixpkgs.nixlore.dev>
In-Reply-To: <516408.patch.8673085b0311@nixpkgs.nixlore.dev>
References: <516408@nixpkgs.nixlore.dev> <516408.patch.8673085b0311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516408#discussion_r3246714661
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motus/package.nix b/pkgs/by-name/mo/motus/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    description = "Dead simple password generator";
> +    homepage = "https://github.com/oleiade/motus";
> +    changelog = "https://github.com/oleiade/motus/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ britter ];
> +    mainProgram = "motus";
> +  };
> +})

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "motus";
  version = "0.4.0";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "oleiade";
    repo = "motus";
    tag = "v${finalAttrs.version}";
    hash = "sha256-lMNXg6YYTxAycxOiVtBGrSHpccLwerIQcY25K/NkqMo=";
  };

  cargoHash = "sha256-6MKEHnB2MJVB4cNvz3JYlhuzxhzsA+Pq5OkpLNoAEyU=";

  # The CLI crate version was not bumped to match the v0.4.0 release tag:
  # https://github.com/oleiade/motus/issues/58
  postPatch = ''
    substituteInPlace crates/motus-cli/src/main.rs \
      --replace-fail '#[command(version = "0.3.1")]' '#[command(version = "${finalAttrs.version}")]'
  '';

  buildAndTestSubdir = "crates/motus-cli";
  buildNoDefaultFeatures = !withClipboard;

  buildInputs = lib.optionals (withClipboard && stdenv.hostPlatform.isLinux) [ libxcb ];

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Dead simple password generator";
    homepage = "https://github.com/oleiade/motus";
    changelog = "https://github.com/oleiade/motus/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ britter ];
    mainProgram = "motus";
  };
})
```
