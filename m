From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/n8n: null handling in environment options
Date: Wed, 25 Feb 2026 17:32:49 +0000
Message-ID: <493937.c3960835400@nixpkgs.nixlore.dev>
In-Reply-To: <493937@nixpkgs.nixlore.dev>
References: <493937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493937#issuecomment-3960835400
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I’ve managed to get it building with this workaround. However, a proper upstream fix is still the preferred long-term solution.
```nix
{ lib, ... }:
{
  services.n8n = {
    enable = true;
    openFirewall = true;
    environment.N8N_PORT = 5678;
    environment.N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS = "false";
    environment.N8N_RUNNERS_AUTH_TOKEN_FILE = lib.mkForce null;
  };

  systemd.services.n8n.serviceConfig.LoadCredential = lib.mkForce [ ];
  systemd.services.n8n.environment.N8N_RUNNERS_AUTH_TOKEN_FILE = lib.mkForce null;
}
```
