From: "lemming104" <lemming104@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Fri, 02 Oct 2026 23:23:57 +0000
Message-ID: <554503.c5963033788@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#issuecomment-5963033788
X-GitHub-Login: lemming104
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contributor to the upstream project here.

Is this intended to be used for end-users to install and _play_  Doom content using Helion, or as a way to get a development version installed?  I may be misreading this because I don't use Nix, but it appears that you are building from source and pointing `dotnet build` at `Client/Client.csproj`, which is not really recommended since it produces an `Any` build--certainly useful if you want to hook a debugger onto it, but not optimal by any means if you just want the game.  You'll get binary dependencies for all three platforms and a bunch of other random goop in the output directory.

Our official releases, as available in binary form, are built either as platform-specific self-contained and trimmed (thus not requiring the end user to have an SDK or even a runtime on their system), or as AOT executables with the top-level native dependencies statically linked. 

I don't really understand what the use case is for packaging a pointer to a snapshotted release version of our project, and pulling down numerous build and runtime dependencies that users wouldn't need if they just went to our Releases page and downloaded any of the artifacts published there (which are produced through a Github CI pipeline).   To me, this doesn't really seem to serve the interests of either the prospective users or dev contributors of the software.
