From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: disk resources give 'Drive not found for target: /dev/nvme0n1p4' and information does not show
Date: Mon, 20 Apr 2026 01:13:28 +0000
Message-ID: <500003.c4277296068@nixpkgs.nixlore.dev>
In-Reply-To: <500003@nixpkgs.nixlore.dev>
References: <500003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500003#issuecomment-4277296068
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Based on the docs](https://gethomepage.dev/widgets/info/resources/) homepage-dashboard uses a mount point instead of a raw device such as `/dev/nvme0n1p4`.

When I tried with this config I got the expected results, no changes to the hardening required.

```nix
  services.homepage-dashboard = {
    enable = true;
    widgets = [
      {
        resources = {
          disk = [
            "/boot"
          ];
          expanded = true;
          label = "Storage";
        };
      }
    ];
  };
```
