From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: apply `openDefaultPorts` even if `enable` is `false`
Date: Fri, 03 Oct 2025 15:01:14 +0000
Message-ID: <444738.c3366075099@nixpkgs.nixlore.dev>
In-Reply-To: <444738@nixpkgs.nixlore.dev>
References: <444738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444738#issuecomment-3366075099
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the convention we have is that a top-level `enable` mkIfs the entire block that sets everything that service does. I'm not aware of this being documented anywhere.

I think it'd be cleaner for systems that are enabling syncthing in a way that doesn't involve this module's system service to add ports to the list of open firewall ports directly instead of relying on a single toggle breaking that convention.
