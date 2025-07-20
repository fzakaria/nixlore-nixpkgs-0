From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Sun, 20 Jul 2025 15:51:53 +0000
Message-ID: <426875.c3094614940@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3094614940
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this (from the previous PR, but nothing substantial has changed since then) for both log processors and local API servers using systemd-nspawn containers on my home server, and it works well. The CrowdSec console is also able to see my setup.

Here's a diagram of my setup:
https://github.com/user-attachments/assets/2b019bf7-4ce6-4625-9cf3-74208ebb3088

Legend:
1. Blue box: A host/NixOS installation (either a physical machine or a VM).
2. Red box: A systemd-nspawn container that has a veth pair with the host.
3. Yellow box: A systemd-nspawn container that only has bridge networking (with other containers), i.e. it can only access the internet through red boxes.
4. Green box: A systemd service.

For this setup, I only had to change the following in this crowdsec.nix file:
1. I changed `RestartSec` of the crowdsec systemd service to 5, since I observed that after syncing with the CrowdSec hub, it would shut itself down and the logs say to reload the service. So now I just have to wait 5s for the service to reload, and not 60s. Although, this issue is probably because the containers are ephemeral, and whatever it downloads from the hub is expected to be persisted.
2. I had to remove the `~@privileged` syscall limit (i.e. allowing `@privileged` syscalls) from the service config of the crowdsec systemd service. Otherwise, the log processors would crash from a SIGSYS, which is presumably systemd killing it because it tried to use that syscall. Note that I'm running the service as root (which should be fine, since the container is using user namespacing, so root in the container is some random user in the host), which explains the issue. I'm running it as root, since otherwise I don't know how to allow the crowdsec service in the container to read my SOPS-nix secrets.
3. **EDIT:** I also had to add the `crowdsecurity/linux` collection to the hub collections whenever I want to use a log processor. For example, if I wanted to use the `LePresidente/authelia` collection, just adding that to the collections lists didn't work (as in, the authelia parser crashed). I had to also add the Linux collection.
4. **EDIT:** `openFirewall` only opens 6060 and 8080. If I change the port via `settings.general.api.server.listen_uri`, then it doesn't open the custom port. IDK if this is the usual behaviour in NixOS modules, but it's something that I noticed.

I'm a noob at self-hosting, so some of these issues might be just misconfigurations/stupid decisions from my side.
