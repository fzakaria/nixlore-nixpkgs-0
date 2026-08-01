From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sat, 01 Aug 2026 02:19:24 +0000
Message-ID: <544831.rc3694360800@nixpkgs.nixlore.dev>
In-Reply-To: <544831.patch.3ab69ab334af@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev> <544831.patch.3ab69ab334af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#discussion_r3694360800
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/wrapper.nix b/pkgs/applications/networking/instant-messengers/discord/wrapper.nix
> @@ -0,0 +1,261 @@
> [...]
> +    echo '${builtins.toJSON (lib.mapAttrs (_: mod: { installedVersion = mod; }) moduleVersions)}' \
> +      > "$modules_dir/installed.json"
> +  '';
> +
> +  disableBreakingUpdates =
> +    runCommand "disable-breaking-updates.py"
> +      {
> +        pythonInterpreter = "${python3.interpreter}";

```suggestion
        pythonInterpreter = python3.interpreter;
```
