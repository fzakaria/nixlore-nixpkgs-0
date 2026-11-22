From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfontenc: 1.1.9 -> 1.1.10, libxfont_2: 2.0.9 -> 2.0.10
Date: Sun, 22 Nov 2026 06:45:14 +0000
Message-ID: <590490.c7075509264@nixpkgs.nixlore.dev>
In-Reply-To: <590490@nixpkgs.nixlore.dev>
References: <590490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590490#issuecomment-7075509264
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not certain, but from what i can tell, the answer is yes. all of the changed code looks like it's on the old 1.5 branch, as well, so i'd assume it's also vulnerable. i found that at least one distro patched it as well: https://alas.aws.amazon.com/AL2/ALAS2-2026-4144.html.

upstream explicitly does not support the 1.x branch though, so i wonder if we should just fully drop it? in nixpkgs, it looks like it's "only" a propagated dep of xorg-server, which doesn't need it itself.

(and if looking at that, note that xorg-server itself only has ≈230 dependents. the labels on xorg-server updates tend to "lie" a bit since xvfb inherits `version` and `src` from xorg-server.)
