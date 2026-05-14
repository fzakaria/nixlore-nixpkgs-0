From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add pygobject3 and dbus-python to keyd-application-mapper script dependencies
Date: Thu, 14 May 2026 18:22:00 +0000
Message-ID: <478140.rc3243408302@nixpkgs.nixlore.dev>
In-Reply-To: <478140.patch.77003235d6b9@nixpkgs.nixlore.dev>
References: <478140@nixpkgs.nixlore.dev> <478140.patch.77003235d6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478140#discussion_r3243408302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyd/package.nix b/pkgs/by-name/ke/keyd/package.nix
> @@ -27,7 +27,11 @@ let
>          --replace-fail /bin/sh ${runtimeShell}
>      '';
>  
> -    propagatedBuildInputs = with python3Packages; [ xlib ];
> +    propagatedBuildInputs = with python3Packages; [
> +      xlib
> +      pygobject3
> +      dbus-python

```suggestion
      pygobject3.out
      dbus-python.out
```
we want to avoid the extra outputs of those packages.
