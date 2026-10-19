From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ntfy-sh: fix integer interpolation + basic nginx configuration
Date: Mon, 19 Oct 2026 07:15:29 +0000
Message-ID: <575693.c6261819622@nixpkgs.nixlore.dev>
In-Reply-To: <575693@nixpkgs.nixlore.dev>
References: <575693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575693#issuecomment-6261819622
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There was an evaluation error on the port integer being used, which needed to be cast to a string.

Oops, good fix, thanks!

> Besides that, all the modules I looked at do not enable nginx and does not enforce SSL, that's up to the user to enable.

Are you sure? A cursory grep for `services.nginx =` suggests we have around a 100 modules with nginx integration and most of them open their block with `enable = true`. Requiring a double opt-in seems unnecessary.

`forceSSL` is used more rarely, typically as `forceSSL = lib.mkDefault true`. Perhaps we should adopt the latter instead of removing it entirely, especially since ntfy would typically run in a VLAN-less environment crossing device boundaries?
