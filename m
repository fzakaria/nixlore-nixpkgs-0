From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Tue, 17 Mar 2026 13:58:58 +0000
Message-ID: <500021.c4075180447@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021#issuecomment-4075180447
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that a custom mkDerivation seems to make packaging more complex than necessary at this point. If there is more code to be saved or it makes it more convenient, I think we can add a helper/wrapper for fetchFromGitHub. Otherwise I’d also suggest to just use fetchFromGitHub. It keeps things simple.

Regarding checkouts, I think most people (aka everyone but @LunNova who does mass regular rebuilds anyway ;)) are better of if we separately download only the needed pieces per package.
If someone wants to patch a package locally or one of the many doesn’t build on hydra, it’s much nicer if you only need to download the sparse checkout for that package instead of downloading everything just to not use most of it.
