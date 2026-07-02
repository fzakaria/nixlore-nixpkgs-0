From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-authentication-service: fail read secret file
Date: Thu, 02 Jul 2026 02:11:22 +0000
Message-ID: <537365.c4861572399@nixpkgs.nixlore.dev>
In-Reply-To: <537365@nixpkgs.nixlore.dev>
References: <537365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537365#issuecomment-4861572399
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right; my example implementation could not have worked.
Here is a better implementation :
```nix
let
  unitName = "matrix-authentication-service.service";
  credentialPath = name: "/run/credentials/${unitName}/${name}";
in
{
  options.services.matrix-authentication-service.credentials = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = { };
    description = ''
      Name -> source file path. Exposed to the unit via LoadCredential and
      readable inside the service at /run/credentials/${unitName}/<name>.
    '';
  };

  config.systemd.services.matrix-authentication-service.serviceConfig.LoadCredential =
    (lib.imap0 (i: path: "config-${toString i}:${path}") cfg.extraConfigFiles)
    ++ (lib.mapAttrsToList (name: path: "${name}:${path}") cfg.credentials);
}
```
Would be used like :
```nix
services.matrix-authentication-service.credentials."synapse-secret" = "/run/agenix/synapse-shared";
services.matrix-authentication-service.settings.matrix.secret_file =
  "/run/credentials/matrix-authentication-service.service/synapse-secret";
```
if using `/run/credentials/matrix-authentication-service.service` is not looking good enough, maybe we could expose a simple option  in the module like :
```nix
credentialPath = mkOption {
      type = lib.types.functionTo lib.types.str;
      readOnly = true;
      default = name: "/run/credentials/${unitName}/${name}";
      description = ''
        Function mapping a credential name (as declared in `credentials`)
        to its absolute path inside the running service.
      '';
    };
```
Which could then be used like :
```nix
services.matrix-authentication-service.credentials."synapse-secret" = "/run/agenix/synapse-shared";

services.matrix-authentication-service.settings.matrix.secret_file =
  config.services.matrix-authentication-service.credentialPath "synapse-secret";
```
