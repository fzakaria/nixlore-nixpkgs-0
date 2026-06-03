From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.scp: migrate to pyproject
Date: Wed, 03 Jun 2026 10:41:34 +0000
Message-ID: <527468.rc3347799592@nixpkgs.nixlore.dev>
In-Reply-To: <527468.rc3347447391@nixpkgs.nixlore.dev>
References: <527468@nixpkgs.nixlore.dev> <527468.rc3347447391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527468#discussion_r3347799592
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix

I am not sure what is be the best action for this.

I could of course just modify the comment to state that the test requires ssh on port 10022.

But it seems weird to me that we define a `checkPhase` above, just to disable it.
If we remove the custom `checkPhase`, we can also remove the `doCheck = false`, because the default `checkPhase` doesn't execute the test. The custom `checkPhase` was also never enabled, it was added together with the `doCheck = false` in [this commit](https://github.com/NixOS/nixpkgs/commit/1689c3c53f698c242e28c6e308e048a192ba719e).
