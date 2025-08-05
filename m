From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmylua-ls: init at 0.10.0
Date: Tue, 05 Aug 2025 21:15:59 +0000
Message-ID: <431263.rc2255363970@nixpkgs.nixlore.dev>
In-Reply-To: <431263.r3089751678@nixpkgs.nixlore.dev>
References: <431263@nixpkgs.nixlore.dev> <431263.r3089751678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431263#discussion_r2255363970
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emmylua_ls/package.nix b/pkgs/by-name/em/emmylua_ls/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildAndTestSubdir = "crates/emmylua_ls";
> +
> +  cargoHash = "sha256-MIGYx1qMxsCCq3QkFeOuKbM4w/sJ2K0T+SRIDJQjf/8=";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/emmylua_ls";
```
Usually we prefer hard-coding the binary name here.
