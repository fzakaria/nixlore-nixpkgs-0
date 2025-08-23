From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: Expose systemd service settings in module
Date: Sat, 23 Aug 2025 16:40:57 +0000
Message-ID: <436224.c3217163855@nixpkgs.nixlore.dev>
In-Reply-To: <436224@nixpkgs.nixlore.dev>
References: <436224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436224#issuecomment-3217163855
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to change `LimitNOFILE` because I was seeing some "fsnotify too many files" errors and this was suggested as a fix (unsure if it has worked yet). I just did this:

` systemd.services.k3s.serviceConfig."LimitNOFILE" = pkgs.lib.mkForce "infinity";`

I could see a use case for other options like ExecCondition or ExecPre or sandboxing/etc systemd options but I am unsure at what point it is beyond the scope of the module.
