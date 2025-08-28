From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make activation scripts scalable by splitting them
Date: Thu, 28 Aug 2025 10:41:30 +0000
Message-ID: <433509.c3232961261@nixpkgs.nixlore.dev>
In-Reply-To: <433509@nixpkgs.nixlore.dev>
References: <433509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433509#issuecomment-3232961261
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we could move the perl-based user creation logic to a systemd service (which is alraedy the case when using the alternatives that use userborn or systemd-sysusers), then age-nix (and sops-nix) could just always do their activation in systemd units instead of in the activation script, which would make all of this a lot nicer.

Both age-nix and sops-nix already implement the logic for this, if you use userborn or systemd-sysusers, then they don't use the activation script and do their activation in systemd units instead. If we could do the same for the perl-based user setup, then we can also remove the activation-script code paths from both of those projects.

I haven't reviewed this PR yet, but in general I think we should try to migrate as many things as possible out of the activation script and into systemd units.
