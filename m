From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udpipe1: init at version 1.4.0
Date: Sun, 01 Mar 2026 06:45:49 +0000
Message-ID: <458819.rc2868530915@nixpkgs.nixlore.dev>
In-Reply-To: <458819.rc2868390422@nixpkgs.nixlore.dev>
References: <458819@nixpkgs.nixlore.dev> <458819.rc2868390422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819#discussion_r2868530915
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udpipe1/package.nix b/pkgs/by-name/ud/udpipe1/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  stdenv,
> +  fetchgit,
> +  testers,
> +  versionCheckHook,
> +  udpipe1,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

Removing this gives me 

```
nix-build -A udpipe1
error:
       … while evaluating a branch condition
         at /home/me/src/nixpkgs/lib/customisation.nix:316:5:
          315|     in
          316|     if missingArgs == { } then
             |     ^
          317|       makeOverridable f allArgs

       … while calling the 'removeAttrs' builtin
         at /home/me/src/nixpkgs/lib/attrsets.nix:663:28:
          662|   */
          663|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          664|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'src'
       at /home/me/src/nixpkgs/pkgs/by-name/ud/udpipe1/package.nix:31:19:
           30|
           31|   sourceRoot = "${src.name}/src";
             |                   ^
           32|
```

Should `  sourceRoot = "${src.name}/src";` be something else?
