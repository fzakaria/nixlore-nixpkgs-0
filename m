From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Wed, 30 Jul 2025 23:25:37 +0000
Message-ID: <426875.rc2244047472@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2244047472
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,945 @@
> [...]
> +        ---
> +        ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.localConfig.acquisitions}
> +        ---
> +      '';
> +
> +      scriptArray = [
> +        "set -euo pipefail"
> +        "${lib.getExe cscli} hub update"

```suggestion
        "set -euo pipefail"
        "${lib.getExe' pkgs.coreutils "mkdir"} -p '${hubDir}'"
        "${lib.getExe cscli} hub update"
```
I don’t know why this was an issue for me, as it seems others haven’t encountered it, but I needed to add the above to avoid the following error.
```
systemd[1]: Starting CrowdSec agent...
crowdsec-setup[312691]: Downloading /var/lib/crowdsec/state/hub/.index.json
crowdsec-setup[312691]: Error: failed to update hub: failed to create temporary download file for /var/lib/crowdsec/state/hub/.index.json: open /var/lib/crowdsec/state/hub/.index.json.2211147961.download: no such file or directory
systemd[1]: crowdsec.service: Control process exited, code=exited, status=1/FAILURE
systemd[1]: crowdsec.service: Failed with result 'exit-code'.
systemd[1]: Failed to start CrowdSec agent.
```
