From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 28 Apr 2026 17:14:05 +0000
Message-ID: <494870.rc3155970785@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3114032282@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3114032282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3155970785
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

IMO it'd be best to only have one way of how policies get set behind the scenes.
I personally think `policy import` is nicer to use for this due to the reasons above

What we could do though, is something akin to what modules like caddy do, where you have an option to manually declare stuff, as well as higher level ones that get appended to the manual stuff.

Also side-note, you can convert your current policies to nix code for reference like this:
fish
```fish
nix-instantiate --eval --strict --expr \
    "builtins.fromJSON (builtins.readFile $(kopia policy export | psub))" \
    | alejandra -q
```
bash
```bash
temp=$(mktemp)
kopia policy export > $temp
nix-instantiate --eval --strict --expr \
    "builtins.fromJSON (builtins.readFile $temp)" \
    | alejandra -q
```

So roughly:

```nix
services.kopia.some-cool-repo = {
    repository.s3 = { ...};
    passwordFile = {...};
    
    # "raw" passthrough to `policy import`
    policies.entries = {
        # (global) is the official syntax
        "(global)" = { ... };
        
         # kopia allows these three patterns
        "*@host" = { ... }; # for all on that host
        "user@*" = { ... }; # for all with that user
        "user@host" = { ... }; # for all paths with that host/user
        
        "user@host:some-dir" = { ... }; # regular snapshot policy
    };
    policies.declarative = false; # flag to set/unset --delete-other-policies for fully declarative management of policies. false by default to not break anything unexpectedly
    
    # high level interface
    # this supersedes `paths = [ ... ];` as well
    snapshots.my-snapshot = {
        path = "/some-dir"; # have as parameter, several hosts may snapshot the same path but should be kept separate here
        user = "foobar"; # defaults to root?
        host = "my-host"; # defaults to config.networking.hostName
        policy = { ... }; # sugar for policies.entries."foobar@host:some-dir", appends via `lib.recursiveUpdate`
        
        # keep in mind that a user may be configuring multiple machines with one config,
        # so patterns like `timer.enable = config.networking.hostName == "that-one-machine";` would be expected
        timer.enable = true; # whether to use a systemd service/timer
        timer.options = { ... }; # options for the timer
    };
};
```

What do you think?
