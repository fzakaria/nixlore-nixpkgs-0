From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sat, 10 Oct 2026 00:32:16 +0000
Message-ID: <552103.c6091650622@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6091650622
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [`Application`](https://stalw.art/docs/ref/object/application/) has no `name` field, so you'll need to choose something else to match on. personally i'd go with `urlPrefix`, which should be pretty stable

Thanks, I fixed that.

I spent *several more hours* converting my config options to the new format, with a lot of RTFMing, thinking I'd be able to proceed with the migration thereafter. Nuh uh.
I finally got done and wanted to build/check the config first just to be sure and I just keep getting these eval errors, even when evaluating/building another config which should NOT be checking the stalwart options (they SHOULD be gatekept by a `lib.mkIf <condition that evals to false>`)...
attribute xyz missing
```bash

error:
       … while calling the 'seq' builtin
         at /nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/lib/modules.nix:404:18:
          403|         options = checked options;
          404|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          405|         _module = checked (config._module);

       … while calling the 'throw' builtin
         at /nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/lib/modules.nix:376:13:
          375|           else
          376|             throw baseMsg
             |             ^
          377|         else

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'cf_dns_api_token' missing
       at /nix/store/pk370yhl5my5ab64qsjq7979hgwi7n5m-source/modules/homelab/personal/mail-server.nix:214:78:
          213|                     description = "Cloudflare";
          214|                     secret = variant "File" { filePath = config.sops.secrets.cf_dns_api_token.path; };
             |                                                                              ^
          215|                   };

```
Or if I try commenting the `secret = ...` line:
```bash

error:
       … while calling the 'seq' builtin
         at /nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/lib/modules.nix:404:18:
          403|         options = checked options;
          404|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          405|         _module = checked (config._module);

       … while calling the 'throw' builtin
         at /nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/lib/modules.nix:376:13:
          375|           else
          376|             throw baseMsg
             |             ^
          377|         else

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'stalwart' missing
       at /nix/store/calbdcxrcs9bf12ds5gx13z26ilj8gp4-source/modules/homelab/personal/mail-server.nix:179:76:
          178|                     protocol = "http";
          179|                     bind = [ "[::]:${toString config.homelab.proxy.targets.stalwart.port}" ];
             |                                                                            ^
          180|                     tlsImplicit = true;
```
My guess is that `services.stalwart.provision.objects.<name>.objects`'s type `lib.types.attrsOf lib.types.attrs` is making it so the expression is evaluated eagerly when imported? And thus other values which are gatekept succesfully by the `lib.mkIf`, in this case the sops secret or the custom option I defined `homelab.proxy.targets`, come up as missing? I don't know all that much about the nixpkgs lib types but I do know I'm able to use references to `config` in many, many other nixos modules...
I'd really appreciate being able to reference other values and not have to hardcode some things in the provision.objects section.
Fixed that problem by redefining all the options with this instead, not sure if it's the cleanest approach though:
```diff
               objects = lib.mkOption {
-                type = lib.types.attrsOf lib.types.attrs;
+                type = lib.types.lazyAttrsOf lib.types.attrs;
                 description = "The objects in the set. Attribute names define IDs that can be referenced with `#name` elsewhere where an ID is expected.";
               };
```
Then I hit this problem:

attribute 'bind' missing
```bash

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.firewall.serviceConfig':

       … while evaluating definitions from `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/modules/services/networking/firewall-iptables.nix':

       … while evaluating the option `networking.firewall.allInterfaces.default.allowedTCPPorts':

       … while evaluating definitions from `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source/nixos/modules/services/networking/firewall.nix':

       … while evaluating the option `networking.firewall.allowedTCPPorts':

       … while evaluating definitions from `/nix/store/1cax0nydra5rix5m8b4ffgyv6ad3rijl-source/nixos/modules/services/mail/stalwart':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'bind' missing
       at «github:0x57e11a/nixpkgs/3c28927584e70c6d2b2e08f2acb7e97099680082?narHash=sha256-T3V%2BXMrVrEKyZrUc9AGS%2BDum6cV8wBP%2B1ZHxU9x0iZA%3D»/nixos/modules/services/mail/stalwart/default.nix:422:89:
          421|             let
          422|               parseAddresses = listeners: lib.flatten (lib.mapAttrsToList (name: value: value.bind) listeners);
             |                                                                                         ^
          423|               splitAddress = addr: lib.splitString ":" addr;
```
Which was due to the example listener config for manageSieve I blindly copied over from the aforementioned [stalwart.md](https://github.com/NixOS/nixpkgs/blob/3c28927584e70c6d2b2e08f2acb7e97099680082/nixos/modules/services/mail/stalwart/stalwart.md), the option `local-port` does not exist; `bind` is expected:
```nix
            listener-sieve = {
              name = "sieve";
              protocol = "manageSieve";
              local-port = 4190;
              tlsImplicit = false;
            };
```
So you might wanna update that example, as well as the example within the module options' example which use an attrset of bool values which is also incorrect:
```nix
        example = {
          NetworkListener = {
            reconcile = false;
            match = [ "name" ];
            objects = {
              nl-mgmt = {
                name = "management";
                protocol = "http";
                bind = {
                  "[::]:8080" = true;
                };
              };
              nl-inc = {
                name = "incoming";
                protocol = "submissions";
                bind = {
                  "[::]:465" = true;
                };
                tlsImplicit = true;
              };
            };
          };
        };
```
`nix flake check` doesnt error out anymore! I can finally get to the migration. Or go get some sleep. Idk.

Also, I might as well ask since I'm here:
Seeing as the `bind` option was using an attrset of bool values and now uses a simple list, can the same be said of any configuration option that uses a Set<xyz>? Looking at the [lua code you included](https://github.com/NixOS/nixpkgs/blob/3c28927584e70c6d2b2e08f2acb7e97099680082/nixos/modules/services/mail/stalwart/provision-check-sort.lua#L208) (or just the stalwart nixos wiki at `objects.Domain.objects.main-domain.dnsManagement.publishRecords` which is a set in the schema and defined as a list in nix) it would seem to be the case, I guess I can get rid of my awesome helper with an awesome name I had come up with:
```nix
listToTruthyAttrs = list: lib.listToAttrs (map (v: lib.nameValuePair v true) list);
```
Oh well. I just love answering my own questions don't I? Maybe I just wish the set -> list conversion was explained on the wiki or something.

Sleep it is.

Will update on how the migration went soonish.
