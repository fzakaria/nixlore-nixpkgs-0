From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: add xrdb to PATH
Date: Mon, 21 Sep 2026 20:47:23 +0000
Message-ID: <565236.c5767288568@nixpkgs.nixlore.dev>
In-Reply-To: <565236@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236#issuecomment-5767288568
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if adding the flag back is a good idea (removed in #395817)

As the creator of that PR, it probably wasn't the right way to go about fixing the issue that it did.

It was a while ago, so I might be misremembering but I think the issue was:
- The NixOS COSMIC Flake had its binary cache built from packages defined by the module including overrides
- The compositor package disabled XWayland by default but this was overridden by the module (in the Flake this was fine because the package in the binary cache had XWayland enabled)
- When the Flake was ported to Nixpkgs, the package was built with XWayland disabled but the module still tried to enable it. The binary cache did not have XWayland enabled so the compositor had to be compiled from source by end users.

My "solution" (which is hindsight wasn't good and was discussed in the PR and [almost reverted](https://github.com/NixOS/nixpkgs/pull/397040)) was to remove XWayland from the package entirely and rely on it being available in PATH (as I believe the module enforced).
