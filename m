From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: segfault when opening file
Date: Tue, 29 Jul 2025 08:12:26 +0000
Message-ID: <429237.c3131200492@nixpkgs.nixlore.dev>
In-Reply-To: <429237@nixpkgs.nixlore.dev>
References: <429237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429237#issuecomment-3131200492
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't directly use PRs with replaceDependencies/overlays. Overrides (whether by overlay or replaceDependencies) will always have to *replicate* PR changes, they can't directly *use* PR changes.

You can fetch multiple nixpkgs and use different nixpkgs versions for different packages. However, that is "import from derivation" and tends to be painfully slow. You can also fetch PRs as patches to nixpkgs, but that too is IFD and thus slow.
