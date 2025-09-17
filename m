From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use generate-cacerts.pl to populate trust store
Date: Wed, 17 Sep 2025 13:19:45 +0000
Message-ID: <437528.c3302987392@nixpkgs.nixlore.dev>
In-Reply-To: <437528@nixpkgs.nixlore.dev>
References: <437528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437528#issuecomment-3302987392
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no separate derivation only for openjdk8, it's a conditional based on the version the recipe is called with.

So exposing as a passthru would require other conditionals elsewhere. So instead I went with the separate package, to please the linter. I still personally think it's a bit of bikeshedding, but now it's done anyways.

I updated the PR, and rebuilt openjdk8, as well as re-testing the s3proxy wild with pkgs.cacert explicitly set as in the comment above.

PTAL.
