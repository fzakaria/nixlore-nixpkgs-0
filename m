From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/systemd: add many Varlink APIs since v260
Date: Mon, 22 Jun 2026 12:14:22 +0000
Message-ID: <533730.c4768154761@nixpkgs.nixlore.dev>
In-Reply-To: <533730@nixpkgs.nixlore.dev>
References: <533730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533730#issuecomment-4768154761
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to see this test also _call_ the respective units.
> 
> e.g. I don't think `systemd-mute-console@.service` works as is. It expects `systemd-mute-console` to be in `ExecSearchPath` which I do not think is true atm?

Are you thinking in the initramfs or in the stage 2? `systemd-mute-console@.service` do work: `varlinkctl get-interfaces` will talk to the Varlink socket of `systemd-mute-console@.service`. It can only reply if `systemd-mute-console` exec successfully.
