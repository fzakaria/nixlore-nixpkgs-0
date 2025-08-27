From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Wed, 27 Aug 2025 21:18:22 +0000
Message-ID: <437667.rc2305316999@nixpkgs.nixlore.dev>
In-Reply-To: <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2305316999
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -276,20 +293,7 @@ in
> [...]
> -                ]
> -              )
> -            then
> -              "anubis"
> -            else
> -              null;
> -
> +          RuntimeDirectory = settingsToRuntimeDirectory instance.settings;

To explain a bit the expression:

```nix
nix-repl> settingsToUnixSocketAddrs = settings:
              builtins.filter (x: x != "") [
                (optionalUnixAddr settings.BIND_NETWORK settings.BIND)
                (optionalUnixAddr settings.METRICS_BIND_NETWORK settings.METRICS_BIND)
              ]

nix-repl> runtimeDirectoryPrefix = "/run/anubis/"

nix-repl> unixSocketAddrToRuntimeDirectory = unixSocketAddr:
              assert lib.assertMsg (lib.hasPrefix runtimeDirectoryPrefix unixSocketAddr) "unix socket ${unixSocketAddr} must be located in ${runtimeDirectoryPrefix}";
              lib.removePrefix "/run/" (builtins.dirOf unixSocketAddr)

nix-repl> settingsToRuntimeDirectory = settings:
              lib.unique (
                map unixSocketAddrToRuntimeDirectory (settingsToUnixSocketAddrs settings)
              )

# Default:
nix-repl> settings = {BIND="/run/anubis/anubis.sock"; BIND_NETWORK="unix"; METRICS_BIND="/run/anubis/anubis-metrics.sock"; METRICS_BIND_NETWORK="unix";}

nix-repl> settingsToRuntimeDirectory settings                                                                                                            
[ "anubis" ]

# Instance:
nix-repl> settings = {BIND="/run/anubis/my-instance-1/anubis.sock"; BIND_NETWORK="unix"; METRICS_BIND="/run/anubis/my-instance-1/anubis-metrics.sock"; METRICS_BIND_NETWORK="unix";}

nix-repl> settingsToRuntimeDirectory settings                                                                                                                                        
[ "anubis/my-instance-1" ]

# Multiple RuntimeDirectory (why not):
nix-repl> settings = {BIND="/run/anubis/dir-1/anubis.sock"; BIND_NETWORK="unix"; METRICS_BIND="/run/anubis/dir-2/anubis-metrics.sock"; METRICS_BIND_NETWORK="unix";}                 

nix-repl> settingsToRuntimeDirectory settings                                                                                                                        
[
  "anubis/dir-1"
  "anubis/dir-2"
]

# Assert unix sockets are always located in /run/anubis:
nix-repl> settings = {BIND="/foo/anubis.sock"; BIND_NETWORK="unix"; METRICS_BIND="/run/anubis/anubis-metrics.sock"; METRICS_BIND_NETWORK="unix";}                    

nix-repl> settingsToRuntimeDirectory settings                                                                                                     
error:
       … while calling the 'foldl'' builtin
         at «string»:2:5:
            1|  settings:
            2|     lib.unique (
             |     ^
            3|       map unixSocketAddrToRuntimeDirectory (settingsToUnixSocketAddrs settings)

       … while evaluating a branch condition
         at /nix/store/mr7sbnr7w5250wb2q5m5aw2a0irk2sw0-nixos-25.05/nixos/lib/lists.nix:1865:28:
         1864|   */
         1865|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                            ^
         1866|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: unix socket /foo/anubis.sock must be located in /run/anubis/

# Ignore non unix sockets:
nix-repl> settings = {BIND="..."; BIND_NETWORK="tcp"; METRICS_BIND="..."; METRICS_BIND_NETWORK="tcp";}                                            

nix-repl> settingsToRuntimeDirectory settings                                                          
[ ]
```
