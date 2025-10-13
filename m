From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats/systemd: make format a function
Date: Mon, 13 Oct 2025 10:36:31 +0000
Message-ID: <448460.rc2425887850@nixpkgs.nixlore.dev>
In-Reply-To: <448460.patch.fa6b7ec3d497@nixpkgs.nixlore.dev>
References: <448460@nixpkgs.nixlore.dev> <448460.patch.fa6b7ec3d497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448460#discussion_r2425887850
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -425,10 +425,22 @@ optionalAttrs allowAliases aliases
> [...]
> -    ini {
> -      listsAsDuplicateKeys = true;
> -      inherit mkKeyValue;
> +    rawFormat
> +    // {
> +      generate =
> +        name: value:
> +        builtins.warn

```suggestion
        lib.warn
```

```
$ nix-instantiate -A nixosTests.systemd-journal-upload
error:
       … while evaluating the attribute 'drvPath'
         at /home/arian/Projects/nixpkgs/lib/customisation.nix:429:7:
          428|     // {
          429|       drvPath =
             |       ^
          430|         assert condition;

       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'warn' missing
       at /home/arian/Projects/nixpkgs/pkgs/pkgs-lib/formats.nix:438:18:
          437|         name: value:
          438|         builtins.warn
             |                  ^
          439|           "Direct use of `pkgs.formats.systemd` has been deprecated, please use `pkgs.formats.systemd { }` instead."
```
