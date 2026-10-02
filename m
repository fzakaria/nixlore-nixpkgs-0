From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cline: init at 3.0.65
Date: Fri, 02 Oct 2026 06:18:42 +0000
Message-ID: <568905.rc4163325677@nixpkgs.nixlore.dev>
In-Reply-To: <568905.rc4153151668@nixpkgs.nixlore.dev>
References: <568905@nixpkgs.nixlore.dev> <568905.rc4153151668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568905#discussion_r4163325677
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
> @@ -0,0 +1,286 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +    writableTmpDirAsHomeHook
> +    inetutils
> +  ];
> +  versionCheckProgramArg = "--version";
> +  versionCheckKeepEnvironment = "HOME PATH";

Without preserving `PATH`:

```
Executing versionCheckPhase
Successfully managed to find version 3.0.65 in the output of the command /nix/store/a27bwh4nxbrmhfdrmrdjp9mrvdraiv43-cline-3.0.65/bin/cline --version
/bin/sh: hostname: not found
/bin/sh: head: not found
/bin/sh: hostname: not found
/bin/sh: head: not found
3.0.65
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
/nix/store/a27bwh4nxbrmhfdrmrdjp9mrvdraiv43-cline-3.0.65
```
