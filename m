From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacsPackages.ghostel
Date: Sun, 03 May 2026 03:56:19 +0000
Message-ID: <515993.c4365342218@nixpkgs.nixlore.dev>
In-Reply-To: <515993@nixpkgs.nixlore.dev>
References: <515993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515993#issuecomment-4365342218
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I'm not a big fan to maintain prebuilt binaries in this package because:
1. This package is on unstable version instead of release version, but
   the prebuiltin binary is only for released version.
2. We have to maintain both the lock of the prebuilt binary (hash) and
   zig deps.
   - In addition, different prebuilt binaries have different hash, all
     of them must be maintained.
3. After reading related issue on nixpkgs, zig has fixed objc builds,
   but missing a swift/xcodebuild compatibility.
4. I think it is more simple to download prebuilt binaries with
   ghostel-download-module, in which ghostel must be installed out
   of nix store, because ghostel find the module according to its
   load-file-name.

If you really want to make it work on darwin in nixpkgs, please open a
pr by yourself.
