From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 24 Feb 2026 22:26:52 +0000
Message-ID: <446307.c3955091336@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3955091336
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just came across this PR. I saw that all the `credentials_path` options use `lib.types.path`. Could you relax this, so that I can use systemd credentials? Basically, right now (with NixOS unstable, not this PR), I set these:

```nix
services.crowdsec.settings.general.api.client.credentials_path = lib.mkForce "\${CREDENTIALS_DIRECTORY}/csec-creds";
systemd.services.crowdsec.serviceConfig.LoadCredential = [ "csec-creds:csec-creds" ];
```

This way, CrowdSec should pick up the path to the credentials using the `$CREDENTIALS_DIRECTORY` env var, which is set by systemd (due to the `LoadCredential` argument). However, if you were to force that this option be a path and not any string, I can't load the credential.
