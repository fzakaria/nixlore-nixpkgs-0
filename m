From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sc2-smurf-detector: add package
Date: Thu, 01 Jan 2026 19:06:48 +0000
Message-ID: <475627.rc2656555597@nixpkgs.nixlore.dev>
In-Reply-To: <475627.patch.5c7cde91a747@nixpkgs.nixlore.dev>
References: <475627@nixpkgs.nixlore.dev> <475627.patch.5c7cde91a747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475627#discussion_r2656555597
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sc2-smurf-detector/package.nix b/pkgs/by-name/sc/sc2-smurf-detector/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  meta = {

```suggestion
  ];

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  meta = {
```

This is a nitpick, but perhaps you can add this check hook, so that we can validate the binary is working after the build?

Check the manual for more information: https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
