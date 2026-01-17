From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: add --use-host-network option
Date: Sat, 17 Jan 2026 12:59:04 +0000
Message-ID: <447155.c3763598206@nixpkgs.nixlore.dev>
In-Reply-To: <447155@nixpkgs.nixlore.dev>
References: <447155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447155#issuecomment-3763598206
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course.
Write a simple config to `n8n.nix`:
```nix
{
  nixpkgs.config.allowUnfree = true;
  services.n8n = {
    enable = true;
    openFirewall = true;
  };
  system.stateVersion = "26.05";
}
```

Then:
```bash
nix build ".#nixos-container"
sudo ./result/bin/nixos-container create n8n --config-file n8n.nix --use-host-network
sudo ./result/bin/nixos-container start n8n
sudo systemctl status container@n8n.service
curl http://localhost:5678
sudo ./result/bin/nixos-container destroy n8n
```
