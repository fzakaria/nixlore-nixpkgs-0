From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: enable and default to channel release's dbPath
Date: Tue, 10 Mar 2026 23:46:09 +0000
Message-ID: <489532.rc2915092079@nixpkgs.nixlore.dev>
In-Reply-To: <489532.rc2830840838@nixpkgs.nixlore.dev>
References: <489532@nixpkgs.nixlore.dev> <489532.rc2830840838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489532#discussion_r2915092079
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
> @@ -38,47 +38,57 @@ in
> [...]
> -      command_not_found_handle() {
> -        '${commandNotFound}/bin/command-not-found' "$@"
> -      }
> -    '';
> +  config = lib.mkMerge [
> +    {
> +      programs.command-not-found = {
> +        enable = lib.mkDefault (builtins.pathExists cfg.dbPath);

@SuperSandro2000 Actually, it's not IFD. I was confused about CppNix's documentation about what IFD is.

I asked on nixos discourse [here](https://discourse.nixos.org/t/does-importing-a-store-path-consitute-import-from-derivation-ifd/76060) and was told that importing a store path is not the same as importing a derivation (constructed with `builtins.derivation`), and is not an IFD.

Furthermore, I have tested to evaluate the module change with `allow-import-from-derivation` set to false. The evaluation proceeded correctly.

```
$ nix repl -f test.nix --option allow-import-from-derivation false
Lix 2.93.3
Type :? for help.
Loading installable ''...
Added 11 variables.
nix-repl> config.programs.command-not-found
{
  dbPath = /home/leana/wt/NixOS/nixpkgs/enable-command-not-found/programs.sqlite;
  enable = true;
}

nix-repl>
```
