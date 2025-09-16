From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use Markers systemd unit property
Date: Tue, 16 Sep 2025 07:51:03 +0000
Message-ID: <439222.c3296355188@nixpkgs.nixlore.dev>
In-Reply-To: <439222@nixpkgs.nixlore.dev>
References: <439222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439222#issuecomment-3296355188
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is more things that run `ExecStop`, e.g. audit and apparmor to clean up rules/profiles respectively. It is not super uncommon, and we can't really make our default depend on whether we define `ExecStop` in nix, because services we load from packages may ship an `ExecStop` that nix is unaware of at eval time.
