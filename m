From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: not possible to upgrade from postgres 16 to 17 (new default on NixOS 25.11)
Date: Mon, 05 Jan 2026 14:15:50 +0000
Message-ID: <476263.c3710616295@nixpkgs.nixlore.dev>
In-Reply-To: <476263@nixpkgs.nixlore.dev>
References: <476263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476263#issuecomment-3710616295
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@staticdev I'm not sure if your issue is the same as op's but it might be worth consulting this section on the stateVersion setting:
https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
namely:

> Do not change this value unless you have manually inspected all the changes it would make to your configuration, and migrated your data accordingly.

Which means I think this behavior is expected - the user needs to migrate their data if they're going to change system.stateVersion and this shouldn't be handled by Nix.
