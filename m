From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: `tailscaled-autoconnect.service` prevents `multi-user.target` from reaching "active" state when server errors
Date: Fri, 24 Oct 2025 11:20:25 +0000
Message-ID: <430756.c3442598622@nixpkgs.nixlore.dev>
In-Reply-To: <430756@nixpkgs.nixlore.dev>
References: <430756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430756#issuecomment-3442598622
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should not **prevent** reaching `multi-user.target` as it did before.

The new config using `tailscaled-autoconnect.service` of Type = `notify` should timeout after 90 seconds by default.  If you want to change it, try setting:

> systemd.services.tailscaled-autoconnect.serviceConfig.TimeoutStartSec

systemd.service(5)

If that resolves let me know.  Maybe should be added to docs, or a lower default setting for this service.

If not, systemd-analyze output would be nice.
