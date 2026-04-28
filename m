From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 28 Apr 2026 15:25:12 +0000
Message-ID: <494870.rc3155288727@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3114032282@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3114032282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3155288727
X-GitHub-Login: efficacy38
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

Sounds good.

So, if we want to implement this feature, we can set up our schema as follows.

```
services.kopia.some-cool-repo = {
    repository.s3 = { ...};
    passwordFile = {...};
    paths = [...];
    globalPolicy = {};          // means root policy for this repo or path(if we make null become unset, this must have a policy for this kopia repo)
    policies = {
        "some-subdir" = { retention = {...};};
    };
};
```

This structure is good for our current Nix implementation, and the next problem is how we structure the next path(import). Currently, I don't have a good mindset to handle the raw policy option definition. Should I split the 2 options into one for a structured policy and one for a JSON text policy at your aspect?
