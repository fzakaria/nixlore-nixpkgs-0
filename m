From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Sun, 23 Nov 2025 13:13:55 +0000
Message-ID: <459211.rc2554070124@nixpkgs.nixlore.dev>
In-Reply-To: <459211.rc2515969939@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.rc2515969939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2554070124
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -53,23 +60,44 @@ buildGoModule rec {
> [...]
> +  versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = [ "HOME" ];
>    installCheckPhase = ''
>      runHook preInstallCheck
>      $out/bin/nerdctl --help
> -    $out/bin/nerdctl --version | grep "nerdctl version ${version}"
>      runHook postInstallCheck
>    '';

If #463218 gets merged, the current `--help` check will be taken out of this package.
I think checking just one flag is enough for the `installCheck`.
Please tell me if you want to keep it here.
