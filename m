From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Feb 2026 08:50:30 +0000
Message-ID: <446307.c3957737675@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3957737675
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I just came across this PR. I saw that all the `credentials_path` options use `lib.types.path`. Could you relax this, so that I can use systemd credentials? Basically, right now (with NixOS unstable, not this PR), I set these:
> 
> ```nix
> services.crowdsec.settings.general.api.client.credentials_path = lib.mkForce "\${CREDENTIALS_DIRECTORY}/csec-creds";
> systemd.services.crowdsec.serviceConfig.LoadCredential = [ "csec-creds:csec-creds" ];
> ```
> 
> This way, CrowdSec should pick up the path to the credentials using the `$CREDENTIALS_DIRECTORY` env var, which is set by systemd (due to the `LoadCredential` argument). However, if you were to force that this option be a path and not any string, I can't load the credential.

From this line:
```nix
systemd.services.crowdsec.serviceConfig.LoadCredential = [ "csec-creds:csec-creds" ];
```
you are setting the path to `csec-creds` by the second `csec-creds`. Is the second `csec-creds` a placeholder for the actual path? If yes, why can't you use the actual path?

I'd really like to stick to `lib.types.path` because we are doing some extra work (like automatically enrolling to the online console) which would make it more complex to do if we also need to support any type of `LocalCredential` variables (if I'm understanding your use case correctly :eyes: )
