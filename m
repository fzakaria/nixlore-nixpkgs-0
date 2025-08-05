From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: fix building on darwin
Date: Tue, 05 Aug 2025 22:46:31 +0000
Message-ID: <431276.c3156852715@nixpkgs.nixlore.dev>
In-Reply-To: <431276@nixpkgs.nixlore.dev>
References: <431276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431276#issuecomment-3156852715
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that's not a bug: anything you pass to `mkDerivation` becomes an environment variable, including all of the build phases/etc. that necessarily means they need to be evaluated. The result is that `$runtimeDependencies` is accessible from the builder as an array of Nix store paths, which I assume is also how it winds up being plumbed through to the patched binary in the first place.
