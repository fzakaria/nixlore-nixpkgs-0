From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plover-lapwing-aio: init at 1.5.0
Date: Sun, 10 May 2026 14:30:22 +0000
Message-ID: <517588.c4415529298@nixpkgs.nixlore.dev>
In-Reply-To: <517588@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588#issuecomment-4415529298
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry to hear that, but adding a plugin to `python3Packages.plover`'s dependency doesn't sound right to me. As a Python package, `plover` could be a dependency of a Plover plugin, but not the other way around.

This is exactly the mechanism plover-flake uses

https://github.com/opensteno/plover-flake/blob/8c313794f2f1548eeb350a04c68e887eaeac9c94/flake.nix#L77-L81

> Considering that Plover discovers plugin by iterating through all installed Python packages and modules (which the Plover upstream documented explicitly), placing Plover the Python package and its dependencies into the same environment using `python3.withPackages` is the most reliable way to make a plugin available.

That might work. Regardless, none of this blocks this current PR; once a follow-up PR tries to add a plugin system it can make any changes it needs then.
