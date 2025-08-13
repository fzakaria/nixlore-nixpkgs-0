From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: add root directory ownership check
Date: Wed, 13 Aug 2025 19:57:57 +0000
Message-ID: <432399.c3185474300@nixpkgs.nixlore.dev>
In-Reply-To: <432399@nixpkgs.nixlore.dev>
References: <432399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432399#issuecomment-3185474300
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the mount point's ownership reflects what will become the installed system's `/` ownership

This isn’t true if you’re assembling a system image (which wouldn’t necessarily happen in a Nix build) or something to use with `chroot` (though a full NixOS install may not be the correct approach for the latter, but potentially with `boot.isContainer` it could make sense).

I’m not sure there’s a good heuristic here. *Maybe* doing it only if the directory is a mount point? But I’m not confident that wouldn’t break some use cases.

If we do add it, it could be a warning rather than an error, or at least have an opt‐out flag.
