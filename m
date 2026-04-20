From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 20 Apr 2026 22:32:54 +0000
Message-ID: <494870.rc3114032282@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3114032282
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
> @@ -0,0 +1,273 @@
> [...]
> +          kopiaExe = lib.getExe cfg.package;
> +          policyArgs = lib.concatStringsSep " " (mkPolicyArgs backup);
> +          policyScript = ''
> +            set -euo pipefail
> +            export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
> +
> +            ${lib.concatMapStringsSep "\n" (path: ''
> +              ${kopiaExe} policy set ${lib.escapeShellArg path} ${policyArgs}

Have you considered using `kopia policy import`? It's basically made for this specific scenario, and it'd allow replacing all the CLI arg handling with a single `builtins.toJSON`

This would also allow
- seamless forward compat: if kopia adds a new option, it's immediately usable without any changes to the module (albeit with a warning from nix not recognizing the option)
- fully declarative management of all kopia policies via optionally enabling `--delete-other-policies`

One caveat: it requires the username and hostname, as policies are expected to be fully specified as `path:user@host` in the imported json
