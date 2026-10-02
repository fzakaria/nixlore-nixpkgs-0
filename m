From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Fri, 02 Oct 2026 23:56:37 +0000
Message-ID: <554503.c5963328718@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#issuecomment-5963328718
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Contributor to the upstream project here.
> 
> Is this intended to be used for end-users to install and _play_ Doom content using Helion, or as a way to get a development version installed? I may be misreading this because I don't use Nix, but it appears that you are building from source and pointing `dotnet build` at `Client/Client.csproj`, which is not really recommended since it produces an `Any` build--certainly useful if you want to hook a debugger onto it, but not optimal by any means if you just want the game. You'll get binary dependencies for all three platforms and a bunch of other random goop in the output directory.
> 
> Our official releases, as available in binary form, are built either as platform-specific self-contained and trimmed (thus not requiring the end user to have an SDK or even a runtime on their system), or as AOT executables with the top-level native dependencies statically linked.
> 
> I don't really understand what the use case is for packaging a pointer to a snapshotted release version of our project, and pulling down numerous build and runtime dependencies that users wouldn't need if they just went to our Releases page and downloaded any of the artifacts published there (which are produced through a Github CI pipeline). To me, this doesn't really seem to serve the interests of either the prospective users or dev contributors of the software.

@lemming104 Hi! Thanks so much for dropping by, and for your work on Helion. It's great to get input directly from an upstream developer.

To answer your main question: this PR is intended for end-users to easily install and play Helion on NixOS and other systems using the Nix package manager.

You bring up some good points. Nix/NixOS does work somewhat differently from traditional Linux distributions. In particular, NixOS does not have the conventional /usr and /lib filesystem layout that many prebuilt Linux binaries assume. Dynamically linked binaries built for conventional Linux distributions therefore often need additional work to run correctly on NixOS. Building from source within Nix lets the package be linked against the libraries provided by the Nix environment and makes the result reproducible.

You're also absolutely right that end-users shouldn't need the .NET SDK. They don't: the SDK and other build-time dependencies are only inputs to the Nix build. For users installing the package, Nix can substitute the resulting build from a binary cache, so they don't need to build it locally or install the SDK themselves.

Your criticism of using dotnet build against Client/Client.csproj is also valid. That's not the appropriate way to produce an optimized end-user build, and the resulting output contains artifacts that aren't necessary for a normal game installation.

The intention is to produce something closer to the official release artifacts, while still integrating properly with Nix. We will definitely look at using the appropriate dotnet publish/buildDotnetModule configuration and the platform-specific publish options (described in INSTALL.adoc), rather than treating a plain dotnet build as the final package.

I had only investigated the macOS build so far, since the macOS artifact isn't present in the latest tagged release, so I hadn't yet worked through the release packaging details, our main question currently was macOS compatibility.

Thanks again for the detailed feedback. We'll make the necessary changes before the package is merged.
