From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcan: init at v1.1.1
Date: Sat, 13 Jun 2026 12:50:16 +0000
Message-ID: <531350.rc3407975755@nixpkgs.nixlore.dev>
In-Reply-To: <531350.patch.f674066c06f2@nixpkgs.nixlore.dev>
References: <531350@nixpkgs.nixlore.dev> <531350.patch.f674066c06f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531350#discussion_r3407975755
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcan/package.nix b/pkgs/by-name/gc/gcan/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "gcan";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-3CjET/fLEEyEBsZb0KUXpL70LmSatJDtAcOzGKiBe9E=";
> +  };
> +
> +  cargoHash = "sha256-BVFKBizDSYsz46ESKCLN9jdcEhiYNxQGbG9LSkvNERo=";
> +
> +  passthru.tests.version = testers.testVersion { package = gcan; };

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInpus = [ versionCheckHook ];
```
[versionCheckHook is generally prefered over testers.testVersion](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook)

Just don't forget to add versionCheckHook as an input

I tested `--version` with your flake.nix:
Running `nix run github:applicative-systems/gcan -- --version` outputs `gcan 0.1.0` So maybe you forgot to bump the version flag ? (best to do that automatically)
