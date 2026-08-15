From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.opencv: drop opencv override
Date: Sat, 15 Aug 2026 14:47:18 +0000
Message-ID: <544343.c5302744975@nixpkgs.nixlore.dev>
In-Reply-To: <544343@nixpkgs.nixlore.dev>
References: <544343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544343#issuecomment-5302744975
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Amazingly I think it still does need gtk2.

@jbedo @TomaSajt That happened because `rPackages.opencv` was previously using OpenCV build without GTK3 support enabled, only GTK2.

As part of #545459 I also overrode `opencvGtk` so it builds the OpenCV highgui module with GTK3: https://github.com/NixOS/nixpkgs/pull/545459/changes#diff-2fac3552d3301dbb811b2a1ac35e8ea9481a14e0ccef08a29c73d0fc9a357a72 , which is safe as long as you don't use GTK2 directly.

> I have no idea why it was added

That's since https://github.com/NixOS/nixpkgs/pull/293081
