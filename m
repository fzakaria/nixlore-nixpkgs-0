From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: allow empty settings
Date: Wed, 01 Jul 2026 03:17:19 +0000
Message-ID: <506939.c4849943231@nixpkgs.nixlore.dev>
In-Reply-To: <506939@nixpkgs.nixlore.dev>
References: <506939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506939#issuecomment-4849943231
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `system.etc.overlay.mutable = false` 

```
Failed to set up special execution directory in /etc: Read-only file system
... Failed at step CONFIGURATION_DIRECTORY ...
status=241/CONFIGURATION_DIRECTORY
```

Workaround 
`systemd.services.sing-box.serviceConfig.ConfigurationDirectory = lib.mkForce "";`
