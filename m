From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: modules-closure: allowMissing can be an array of module names
Date: Thu, 20 Nov 2025 18:44:39 +0000
Message-ID: <459594.c3559534890@nixpkgs.nixlore.dev>
In-Reply-To: <459594@nixpkgs.nixlore.dev>
References: <459594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459594#issuecomment-3559534890
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like a change that is specific to the luksroot module as well. After looking further into this, it appears that `cryptd` would not strictly be required for luks to operate correctly. Maybe @flokli has more context around the change? I realize it was made quite awhile ago :P (f2a9f9aeab5016d28ab4bcf6da81924ceecdd676).

Assuming `cryptd` is not strictly required for LUKS operation, If we were to go ahead with this change, it might make sense to have the luksroot module be the one to set `boot.initrd.allowMissingModules = [ "cryptd" ]`, since it is also the same module that is trying to load said module. This allows for a sort-of opportunistic loading of modules that might provide better characteristics in some way.

We would need to fix the merge behavior if we wanted this change, it currently does not behave well
```nix
nix-repl> (lib.evalModules {modules = [ {foo = []; }  { foo = true; } {options.foo = lib.mkOption {type = lib.types.oneOf [lib.types.bool (lib.types.listOf lib
.types.str) ]; }; } ]; }).config.foo
error:
       … while evaluating the attribute 'value'
         at /nix/store/p8hfmxxn2jmc19djx14lzq9wjbmg360w-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `foo':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/p8hfmxxn2jmc19djx14lzq9wjbmg360w-source/lib/modules.nix:1192:5:
         1191|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1192|     mergedValue =
             |     ^
         1193|       if isDefined then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `foo' is not of type `boolean or list of string'. TypeError: The option `foo` is neither a value of type `boolean` nor `l
ist of string`, Definition values:
       - In `<unknown-file>': true
       - In `<unknown-file>': [ ]
```
I think I'd rather go with adding a new option that is more inline with the spirit of what I think the luksroot module wants to do: load a module that enables better performance/efficiency/whatever if the module available, but ignore if not available since it is not strictly required for the thing to work.
