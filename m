From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] zig: replace generated dependencies with fixed-output derivations
Date: Sun, 10 May 2026 21:45:47 +0000
Message-ID: <438523.rc3215575410@nixpkgs.nixlore.dev>
In-Reply-To: <438523.rc3186558179@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev> <438523.rc3186558179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523#discussion_r3215575410
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md

Converting the single `build.zig.zon` in the `src` to JSON isn't enough though, since in order for the dependency graph to be fully calculated, the dependencies need to be fetched and _their_ `build.zig.zon` files need to be parsed/fetched.

To be fair, this is what `zon2nix`, `zig2nix`, etc. do, but if we were to split dependencies into separate versions without IFD this seems to require two separate fetches; one to calculate the full JSON dependency lockfile, and the other to fetch each dependency into separate drvs. Hence why I asked if it could be done without IFD, which seemingly it cannot. The only reason the Dart ecosystem can do that is because the `pubspec.lock` file contains all the required dependencies without having to do extra fetching just to calculate those.

I could just be missing something but let me know what your thoughts are.
