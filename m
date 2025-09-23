From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] immich: 1.140.1 -> 1.142.0
Date: Tue, 23 Sep 2025 10:01:19 +0000
Message-ID: <442486.c3323251746@nixpkgs.nixlore.dev>
In-Reply-To: <442486@nixpkgs.nixlore.dev>
References: <442486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442486#issuecomment-3323251746
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What can we do to unblock this? A straightforward solution would be to update `haskellPackages.gi-vips` to 8.0.6 which fixes the build failure, but it seems the haskell package set is a bit special since the derivations seem to be automatically generated with a bunch of scripts (?).
The only change in gi-vips from 8.0.5 to 8.0.6 is fixing this build failure, so I believe it's fine to backport: https://github.com/haskell-gi/haskell-gi/commits/master/bindings/Vips

Another solution could be to override the vips version in the immich derivation directly and leave the vips package at 8.16.1.
