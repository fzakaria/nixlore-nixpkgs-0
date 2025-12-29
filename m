From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Mon, 29 Dec 2025 14:29:45 +0000
Message-ID: <474910.rc2651097923@nixpkgs.nixlore.dev>
In-Reply-To: <474910.patch.8269f796304b@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.patch.8269f796304b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2651097923
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-tools/package.nix b/pkgs/by-name/al/alice-tools/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;

Please keep this as a `passthru.tests`. I don't want builds to fail just because someone somewhere forgot to bump a cosmetic version number.
