From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: set CC env variable in wrapper
Date: Fri, 19 Sep 2025 17:23:32 +0000
Message-ID: <442368.c3313072804@nixpkgs.nixlore.dev>
In-Reply-To: <442368@nixpkgs.nixlore.dev>
References: <442368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442368#issuecomment-3313072804
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is wrong for cross. Needs to be `targetPackages.stdenv.cc` I think. Not sure if we want to make Go pull in a C compiler if it isn’t already in the closure, though? It’d only be relevant for cgo, right? And generally you need a Nix build environment for our compiler wrappers to work properly.
