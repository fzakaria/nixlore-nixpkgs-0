From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: unable to log in
Date: Wed, 24 Jun 2026 21:47:35 +0000
Message-ID: <490431.c4793951063@nixpkgs.nixlore.dev>
In-Reply-To: <490431@nixpkgs.nixlore.dev>
References: <490431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490431#issuecomment-4793951063
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmplt and others: I think the problem is that  in `/nix/store/gb332vacsfns7j6jwbmjc6lmc0f721xv-gdm-50.0/libexec/gdm-wayland-session "gnome-session"` starts the `gnome-session` (apparently a fallback). which errors with exit code 70 which is apparently "couldnt start".

I have to check if `services.displayManager.defaultSession = "sway"` explicitly. in 25.11 that worked out of the box not sure why...
