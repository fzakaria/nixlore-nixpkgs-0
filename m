From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccsync: init at 0.1.5
Date: Sat, 22 Nov 2025 09:28:04 +0000
Message-ID: <456721.rc2552736770@nixpkgs.nixlore.dev>
In-Reply-To: <456721.patch.1be2fe74d673@nixpkgs.nixlore.dev>
References: <456721@nixpkgs.nixlore.dev> <456721.patch.1be2fe74d673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456721#discussion_r2552736770
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccsync/package.nix b/pkgs/by-name/cc/ccsync/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "onsails";
> +    repo = "ccsync";
> +    tag = "ccsync-v${finalAttrs.version}";
> +    hash = "sha256-+Bcm7j5Z7KG1rvHF/oysci1WM7uvw8mDXcNhP4mtQBU=";
> +  };
> +
> +  cargoHash = "sha256-/wL3/Cs4Z23TVqGtcnP3u2j0k4bwUntN9nrtAZDvCig=";
> +

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true,
  
  passthru.updateScript = nix-update-script { };

```
If applicable.
