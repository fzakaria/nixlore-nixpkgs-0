From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: Enable by default
Date: Sun, 26 Apr 2026 16:53:57 +0000
Message-ID: <512584.r4177183683@nixpkgs.nixlore.dev>
In-Reply-To: <512584@nixpkgs.nixlore.dev>
References: <512584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512584#pullrequestreview-4177183683
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So there is `tetrd` which sets `etc."resolv.conf"` and probably needs an opt-out.

In general, we should probably add an assertion, something like this:
 ```nix
   assertions = [
     {
       assertion = !(config.environment.etc ? "resolv.conf");
       message = ''
         networking.resolvconf.enable is true but environment.etc."resolv.conf"
         is also set. Set networking.resolvconf.enable = false if another
         service manages /etc/resolv.conf.
       '';
     }
   ];
 ```
to avoid a silent race condition.

I'm not sure #445496  is fixed by this ? But it's also closed already. Maybe remove that from the commit msg.
