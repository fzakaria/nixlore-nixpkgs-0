From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsoup-2.74.3: Can't get rid of it after upgrading to 25.11
Date: Mon, 15 Dec 2025 12:53:41 +0000
Message-ID: <471013.c3655482606@nixpkgs.nixlore.dev>
In-Reply-To: <471013@nixpkgs.nixlore.dev>
References: <471013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471013#issuecomment-3655482606
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try the following: `nix why-depends /run/current-system nixpkgs#libsoup_2_4` (or `libsoup_2_4.dev`)

I think you can also replace `/run/current-system` with the path to your config in your flake, e.g. `nix why-depends .#myhostname nixpkgs#libsoup_2_4`).

There's also `nix-store --query --referrers` for showing all paths that depend on a given store path
