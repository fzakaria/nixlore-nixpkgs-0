From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 16:55:48 +0000
Message-ID: <494870.rc3040569270@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040569270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
> @@ -0,0 +1,256 @@
> [...]
> +            set -euo pipefail
> +            export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
> +
> +            ${lib.concatMapStringsSep "\n" (path: ''
> +              ${kopiaExe} policy set ${lib.escapeShellArg path} ${policyArgs}
> +            '') backup.paths}
> +          '';
> +        in

```suggestion
        let
          policyArgs = lib.concatStringsSep " " (mkPolicyArgs backup);
          policyScript = pkgs.writeShellScript "kopia-policy-${name}" ''
            set -euo pipefail
            export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"

            ${lib.concatMapStringsSep "\n" (path: ''
              ${lib.getExe cfg.package} policy set ${lib.escapeShellArg path} ${policyArgs}
            '') backup.paths}
          '';
        in
```
