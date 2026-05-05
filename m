From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] zig: replace generated dependencies with fixed-output derivations
Date: Tue, 05 May 2026 15:51:13 +0000
Message-ID: <438523.rc3189801970@nixpkgs.nixlore.dev>
In-Reply-To: <438523.rc3186558179@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev> <438523.rc3186558179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523#discussion_r3189801970
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md

> For lockfiles, if a zon file could be converted to JSON in eval then we can easily work with doing per-dependency fetching.

Can this be done without IFD? The nice thing about the Cargo fetcher being able to use separate derivations is only possible AFAIK because Cargo resolves all of the build files into a single manifest; the current state of Zig tooling needs to fetch dependencies in order to construct the build graph to my knowledge. As such, I opted to extend the `zig build --fetch` approach because I'm not aware of a mechanism that would make this seamless.

I would definitely prefer separate dependencies but I'm just not sure how to do so; I just have to look into it ig, or if you could give me pointers that would be much appreciated.
