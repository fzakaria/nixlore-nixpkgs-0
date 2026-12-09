From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cartopy: fix build
Date: Wed, 09 Dec 2026 21:46:26 +0000
Message-ID: <517131.c7566861000@nixpkgs.nixlore.dev>
In-Reply-To: <517131@nixpkgs.nixlore.dev>
References: <517131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517131#issuecomment-7566861000
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a little and it seems the tests are right to fail here: Cartopy 0.25.0 should not be used with PROJ 9.8, due to an underlying change that would silently give wrong results (drawing data up to 24km off).

The right fix appears to be upgrading to Cartopy 0.26.0 to pick up the fix in https://github.com/SciTools/cartopy/pull/2653
