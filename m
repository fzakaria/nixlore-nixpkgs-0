From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot: No GSettings schemas are installed on the system
Date: Wed, 24 Dec 2025 05:57:09 +0000
Message-ID: <471817.c3688769589@nixpkgs.nixlore.dev>
In-Reply-To: <471817@nixpkgs.nixlore.dev>
References: <471817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471817#issuecomment-3688769589
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Thank you. I'll add a GApps wrapper and open a PR tomorrow. It's annoying to test when can't replicate the issue myself, but I'll at least check it doesn't break. That should resolve this issue too.

I can confirm this is the solution with `nix-shell -p 'flameshot.overrideAttrs (old: {nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ wrapGAppsHook3 ];})'`.
