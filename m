From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modular services: offer semantic interfaces to handle NixOS-specific parts
Date: Tue, 24 Feb 2026 11:57:54 +0000
Message-ID: <490813.c3951229722@nixpkgs.nixlore.dev>
In-Reply-To: <490813@nixpkgs.nixlore.dev>
References: <490813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490813#issuecomment-3951229722
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to get a bit more of a sense of the scale of the challenge here, i went over configuration options set over the few dozen services (in top-level nix files) from categories:

- [`web-servers`](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/web-servers)
- [`matrix`](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/matrix)

going by this, i'm feeling somewhat optimistic.
anecdotally, configuration options set i felt seemed fairly sensible in the service context. these included:

- requested sibling services (see #490688)
- loading relevant packages into the environment
- ensuring availability of used users/groups
- setting permissions on related temp files (`systemd.tmpfiles.rules`)
- creating used configuration files

while modular services may further facilitate module reuse in the desktop context, while i focused more on this server setting, if this might be taken as any indication, i feel like the prospects of porting more things to modular services are looking pretty bright.

to get a better sense of this, we might want to further look into:

- desktop-oriented service modules
- configuration options read (`config.<...>`) rather than set (`config = { ... }`)
