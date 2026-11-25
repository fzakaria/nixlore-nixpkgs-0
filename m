From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.9 -> 1.10.10
Date: Wed, 25 Nov 2026 15:21:45 +0000
Message-ID: <578210.c7166722357@nixpkgs.nixlore.dev>
In-Reply-To: <578210@nixpkgs.nixlore.dev>
References: <578210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578210#issuecomment-7166722357
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are best qualified to adapt my changes to your package.

The crux of the issue is that the sandbox/container doesn't allow access to the Nix store, so the bundled Tor binary can't access the couple of libraries it needs from the underlying distro.

My solution was to copy those libraries into the bundle.

An alternative would be to continue replacing the bundled Tor, but also add in its dependencies to the bundle.
