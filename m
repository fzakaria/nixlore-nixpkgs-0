From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squix: init at 0.4.0-beta
Date: Thu, 30 Apr 2026 21:21:44 +0000
Message-ID: <510711.rc3170919856@nixpkgs.nixlore.dev>
In-Reply-To: <510711.patch.49f5f323e942@nixpkgs.nixlore.dev>
References: <510711@nixpkgs.nixlore.dev> <510711.patch.49f5f323e942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510711#discussion_r3170919856
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squix/package.nix b/pkgs/by-name/sq/squix/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorHash = "sha256-JRmNajvCb57dMo8eggOD1m4N01p2RSK8r49pmBB56Z0=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"
> +  ];
> +

Given that this is a CLI, I'd also add a version checkhook:

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [
    writableTmpDirAsHomeHook
    versionCheckHook
  ];
  versionCheckKeepEnvironment = [ "HOME" ];

```
