From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: migrate nixosTests to systemd-nspawn where appropriate
Date: Sun, 23 Aug 2026 21:10:50 +0000
Message-ID: <555640.c5388482419@nixpkgs.nixlore.dev>
In-Reply-To: <555640@nixpkgs.nixlore.dev>
References: <555640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555640#issuecomment-5388482419
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think switch tests to nspawn is a horrendous idea, as it doesn't test any of the systemd hardening stuff, which do run on every NixOS host, so essentially you're testing something else than what is being ran on actual NixOS hosts. Also in order for one to build nspawn tests they have to use some fucked experimental system features that are poorly documented and have no roadmap for stabilization, might as well require flakes too (LOL).
