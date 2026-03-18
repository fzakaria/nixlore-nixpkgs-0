From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Wed, 18 Mar 2026 21:57:35 +0000
Message-ID: <496820.c4085811769@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4085811769
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am heavily against adding an insecure escape hatch to disable `DynamicUsers=true`, especially for such a security sensitive service like OpenBao, and especially because there are better and more secure ways to solve the issues you are having.
> 
> The issues you mentioned changed over the span of the PR, which is fine. Feel free to correct me, but as I understand you, you want to:
> 
>     1. use `postgresql` instead of `raft` as storage and
> 
>     2. reverse proxy from Caddy to OpenBao using a unix socket with the least permissions possible.
> 
> 
> We already established that postgres peer auth works with `DynamicUser=true`, we just need to set `User=` to some value, like `User=openbao`, and then reference that value in:
> 
> ```nix
> {
>   services.postgresql = {
>     enable = true;
>     ensureUsers = [
>       {
>         name = "openbao";
>         ensureDBOwnership = true;
>       }
>     ];
>     ensureDatabases = [ "openbao" ];
>   };
> }
> ```
> 
> Setting `Group=` too doesn't hurt either, so let's do both:
> 
> ```diff
> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> index 9d75ffbebcb7..16411f8c5b32 100644
> --- a/nixos/modules/services/security/openbao.nix
> +++ b/nixos/modules/services/security/openbao.nix
> @@ -118,6 +118,8 @@ in
>          );
>          ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -SIGHUP $MAINPID";
>  
> +        User = "openbao";
> +        Group = "openbao";
>          StateDirectory = "openbao";
>          StateDirectoryMode = "0700";
>          RuntimeDirectory = "openbao";
> ```
> 
> Awesome, first issue solved, one more to go.
> 
> OpenBao has means to set the file mode, user and group on a unix listener itself and exposes configuration options precisely for this: https://openbao.org/docs/configuration/listener/unix/#unix-listener-parameters
> 
> Meaning we can keep the current `UMask=0077` as is, relax `RuntimeDirectoryMode` slightly and make sure `socket_mode`, `socket_user` and `socket_group` work as intended.
> 
> ```diff
> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> index 16411f8c5b32..814e4181f048 100644
> --- a/nixos/modules/services/security/openbao.nix
> +++ b/nixos/modules/services/security/openbao.nix
> @@ -123,7 +123,7 @@ in
>          StateDirectory = "openbao";
>          StateDirectoryMode = "0700";
>          RuntimeDirectory = "openbao";
> -        RuntimeDirectoryMode = "0700";
> +        RuntimeDirectoryMode = "0755";
>  
>          CapabilityBoundingSet = "";
>          DynamicUser = true;
> @@ -131,7 +131,7 @@ in
>          LockPersonality = true;
>          MemorySwapMax = 0;
>          MemoryZSwapMax = 0;
> -        PrivateUsers = true;
> +        PrivateUsers = "identity";
>          ProcSubset = "pid";
>          ProtectClock = true;
>          ProtectControlGroups = true;
> @@ -154,6 +154,7 @@ in
>            "@system-service"
>            "@resources"
>            "~@privileged"
> +          "@chown"
>          ];
>          UMask = "0077";
>        };
> ```
> 
> With that out of the way, you can either use
> 
> ```nix
> {
>   services.openbao.settings = {
>     listener = {
>       unix = {
>         type = "unix";
>         socket_mode = "0222";
>         socket_user = "openbao";
>         socket_group = "openbao";
>       };
>     };
>   };
> }
> ```
> 
> or even better:
> 
> ```nix
> {
>   services.openbao.settings = {
>     listener = {
>       unix = {
>         type = "unix";
>         socket_mode = "0220";
>         socket_user = "openbao";
>         socket_group = "caddy";
>       };
>     };
>   };
> 
>   systemd.services.openbao = {
>     serviceConfig.SupplementaryGroups = [ "caddy" ];
>   };
> }
> ```
> 
> You could even go as far as creating a dedicated group just for this, which you would then add to both `caddy.service`'s and `openbao.service`'s `SupplementaryGroups=`.
> 
> I am a bit confused as to why you would opt to use `postgresql` instead of `raft`, but that's up to you. But if you do, remember to add `postgresql.target` into the dependency chain like so:
> 
> ```nix
> {
>   systemd.services.openbao = {
>     after = [ "postgresql.target" ];
>   };
> }
> ```
> 
> Finally, since you haven't shared your config, feel free to modify and extend the following patch of `nixos/tests/openbao.nix` if you run into another issue and then post it in a comment, so we are all on the same page.
> 
> ```diff
> diff --git a/nixos/tests/openbao.nix b/nixos/tests/openbao.nix
> index 94e1f0af7ec4..59394d3f45ee 100644
> --- a/nixos/tests/openbao.nix
> +++ b/nixos/tests/openbao.nix
> @@ -24,24 +24,44 @@ in
>            ui = true;
>  
>            listener = {
> -            default = {
> -              type = "tcp";
> -              tls_cert_file = certs.${domain}.cert;
> -              tls_key_file = certs.${domain}.key;
> -            };
> -
>              unix = {
>                type = "unix";
> +              socket_mode = "0220";
> +              socket_user = "openbao";
> +              socket_group = "caddy";
>              };
>            };
>  
> -          cluster_addr = "https://127.0.0.1:8201";
> -          api_addr = "https://${domain}:8200";
> +          disable_clustering = true;
> +          api_addr = "http://localhost";
>  
> -          storage.raft.path = "/var/lib/openbao";
> +          storage.postgresql.connection_url = "postgresql:///openbao?host=/run/postgresql";
>          };
>        };
>  
> +      services.postgresql = {
> +        enable = true;
> +        ensureUsers = [
> +          {
> +            name = "openbao";
> +            ensureDBOwnership = true;
> +          }
> +        ];
> +        ensureDatabases = [ "openbao" ];
> +      };
> +
> +      services.caddy = {
> +        enable = true;
> +        virtualHosts."http://localhost".extraConfig = ''
> +          reverse_proxy unix//${config.services.openbao.settings.listener.unix.address}
> +        '';
> +      };
> +
> +      systemd.services.openbao = {
> +        after = [ "postgresql.target" ];
> +        serviceConfig.SupplementaryGroups = [ "caddy" ];
> +      };
> +
>        environment.variables = {
>          BAO_ADDR = config.services.openbao.settings.api_addr;
>          BAO_FORMAT = "json";
> @@ -57,7 +77,7 @@ in
>  
>        with subtest("Wait for OpenBao to start up"):
>          machine.wait_for_unit("openbao.service")
> -        machine.wait_for_open_port(8200)
> +        machine.wait_for_unit("caddy.service")
>          machine.wait_for_open_unix_socket("${nodes.machine.services.openbao.settings.listener.unix.address}")
>  
>        with subtest("Check that the web UI is being served"):
> ```
> 
> Hope that clears things up. Thank you.

I've distilled [a MWE from the diff you provided](https://codeberg.org/aniva/nixos-examples/src/commit/dea7d3a55a1e7df66ffd0a4f20a4fc3b499ef7d4/test/openbao.nix) and it doesn't work because
```
dial unix /run/openbao/openbao.sock: connect: permission denied
```
I don't think the runtime directory should have permission 0755. It should only be something like 0750.
