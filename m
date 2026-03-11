From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sing-box: `services.sing-box.package` tight coupling with service itself may break service functionality
Date: Wed, 11 Mar 2026 08:00:40 +0000
Message-ID: <498735.c4037247506@nixpkgs.nixlore.dev>
In-Reply-To: <498735@nixpkgs.nixlore.dev>
References: <498735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498735#issuecomment-4037247506
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like XY problem to me.  The X is you want to use your own version of the sing-box package.  The Y is you want to use the NixOS module.  And Y is not a good solution for X because we can't allow arbitrary configurations as they share nothing in common that could be abstracted into a NixOS module.  IMHO the correct solution is to simply not use the NixOS module and create your own version.
