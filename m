From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 07:38:52 +0000
Message-ID: <432251.c3216539009@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216539009
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What the hell, that is the one that *should* be there...

One last shot in the dark:
```nix
systemd.services.NetworkManager.after = [ "local-fs.target" "systemd-tmpfiles-setup.service" ];
systemd.services.gdm.after = [ "local-fs.target" "systemd-tmpfiles-setup.service" ];
```

This ***should not*** fix it, but its worth trying for the off-chance it does. If it doesn't, i think i am at the end of my abilities...
