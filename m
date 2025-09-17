From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test `nixosTests.podman`: sleep: command not found
Date: Wed, 17 Sep 2025 17:36:14 +0000
Message-ID: <443423.c3303963034@nixpkgs.nixlore.dev>
In-Reply-To: <443423@nixpkgs.nixlore.dev>
References: <443423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443423#issuecomment-3303963034
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but the actual problem is that network-online.target is not reached.

Yes. I've stumbled upon this too: https://github.com/containers/podman/issues/24796

Adding 
```nix
systemd.services.podman-network-online-dummy = {
            enable = true;
            description = "This service simply activates network-online.target";
            after = [ "network-online.target" ];
            wants = [ "network-online.target" ];
            wantedBy = [ "multi-user.target" ];
            serviceConfig.ExecStart = "${pkgs.coreutils}/bin/true";
          };
```
to the `rootless`-node fixed it. Unsure, whether it is sufficient to fix the test or if something needs to be added to the podman module. I don't think adding a random service to every system that enables the target is the correct way to go.
