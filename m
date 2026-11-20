From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copybara: 20261026 -> 20261116
Date: Fri, 20 Nov 2026 19:31:25 +0000
Message-ID: <590858.rc4646793971@nixpkgs.nixlore.dev>
In-Reply-To: <590858.patch.b1733209ed3c@nixpkgs.nixlore.dev>
References: <590858@nixpkgs.nixlore.dev> <590858.patch.b1733209ed3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590858#discussion_r4646793971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copybara/package.nix b/pkgs/by-name/co/copybara/package.nix
> @@ -52,11 +53,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  doInstallCheck = !stdenv.hostPlatform.isDarwin;
> +  doInstallCheck = true;
> +  # java takes user.home from passwd (/var/empty in the darwin sandbox), not $HOME
> +  preInstallCheck = ''
> +    export HOME=$TMPDIR
> +    export JAVA_TOOL_OPTIONS="-Duser.home=$HOME"
> +  '';
> +  versionCheckKeepEnvironment = "HOME JAVA_TOOL_OPTIONS";

```suggestion
  versionCheckKeepEnvironment = [ "HOME" "JAVA_TOOL_OPTIONS" ];
```
