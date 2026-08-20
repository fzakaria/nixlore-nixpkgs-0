From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages: splice the package set
Date: Thu, 20 Aug 2026 15:16:16 +0000
Message-ID: <554005.c5357899710@nixpkgs.nixlore.dev>
In-Reply-To: <554005@nixpkgs.nixlore.dev>
References: <554005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554005#issuecomment-5357899710
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating a spliced package set, in my understanding, is embedding separate build and runtime information into the packages themselves. This allows for transparent selection of build-time packages when needed, e.g. in the case of cross compilation.

There's a description of this in: https://github.com/NixOS/nixpkgs/blob/676bb8b57661ab9b36ca576e0910eff919a6a180/pkgs/top-level/splice.nix#L1-L16

So this changes the beam package sets to contain this information, allowing for much more ergonomic introduction of cross compilation to the erlang stack. The alternative is a bunch of manual detection for cross compilation and reconstruction of build-time dependencies.

python, perl, dotnet, and other package sets are using this same `makeScopeWithSplicing'`. It seems to be the proper way to handle this in 2026.
