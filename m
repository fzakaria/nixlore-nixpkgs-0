From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: init at 1.0.29.0, nixos/immichframe: init module
Date: Sun, 07 Dec 2025 21:37:54 +0000
Message-ID: <463563.rc2596624024@nixpkgs.nixlore.dev>
In-Reply-To: <463563.patch.20aa784406c4@nixpkgs.nixlore.dev>
References: <463563@nixpkgs.nixlore.dev> <463563.patch.20aa784406c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463563#discussion_r2596624024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immichframe.nix b/nixos/modules/services/web-apps/immichframe.nix
> @@ -0,0 +1,142 @@
> [...]
> +            ln -s ${format.generate "Settings.json" settingsWithFixedSecretPaths} $out/Settings.json
> +          '';
> +        };
> +        serviceConfig = {
> +          ExecStart = "${lib.getExe cfg.package} --urls=http://localhost:${toString cfg.port}";
> +          LoadCredential = lib.concatMapAttrsStringSep ":" (
> +            apiKeyFile: id: "${id}:${apiKeyFile}"
> +          ) apiKeyFileToId;

```suggestion
```
Please use `utils.genJqSecretsReplacement` instead.
