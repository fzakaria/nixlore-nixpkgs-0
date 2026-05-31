From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib: remove assertMsg, throwIf, and throwIfNot usage
Date: Sun, 31 May 2026 15:44:30 +0000
Message-ID: <524523.rc3330493200@nixpkgs.nixlore.dev>
In-Reply-To: <524523.patch.ed29e1b03101@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev> <524523.patch.ed29e1b03101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523#discussion_r3330493200
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1304,16 +1304,16 @@ rec {
> [...]
> -          concatStringsSep " " (lib.mapAttrsToList (n: v: "[${escapeShellArg n}]=${escapeShellArg v}") value)
> -        })"
> -      else if isList value then
> -        "declare -a ${name}=(${escapeShellArgs value})"
> -      else
> -        "${name}=${escapeShellArg value}"
> -    );
> +    if !(isValidPosixName name) then

[nit]

```suggestion
    if !isValidPosixName name then
```
