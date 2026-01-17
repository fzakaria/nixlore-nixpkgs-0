From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drasl: init at 3.4.2
Date: Sat, 17 Jan 2026 20:49:15 +0000
Message-ID: <480696.c3764324667@nixpkgs.nixlore.dev>
In-Reply-To: <480696@nixpkgs.nixlore.dev>
References: <480696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480696#issuecomment-3764324667
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some differences in both the package and the service compared to the upstream flake, are these intentional and do you think the upstream flake should adopt these changes too? It would be best to keep them in sync IMO.

Yes, the changes are intentional and should probably upstream too. The upstream flake currently has no easy way to specify secrets securely and also uses lib.mdDoc for the description which no longer exists in Nixpkgs:
```
nix-repl> :p nixosConfigurations.ryuzu.options.services.drasl.enable.description
error:
       … while evaluating the attribute 'ryuzu.options.services.drasl.enable.description'
         at /nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source/lib/options.nix:191:7:
          190|       example = true;
          191|       description = "Whether to enable ${name}.";
             |       ^
          192|       type = lib.types.bool;

       error: attribute 'mdDoc' missing
       at /nix/store/kjaxx1c9h4l5mblh9qidaz38spknkd94-source/flake.nix:133:38:
          132|           options.services.drasl = {
          133|             enable = mkEnableOption (lib.mdDoc ''drasl'');
             |                                      ^
          134|             package = mkPackageOption { drasl = self.defaultPackage.${pkgs.system}; } "drasl" { };
```
The changes in the package are mainly to get Drasl building in nixpkgs and get nix-update-script running.
