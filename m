From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wargus: provide interface for supplying game assets
Date: Wed, 07 Oct 2026 23:25:50 +0000
Message-ID: <532473.c6048895283@nixpkgs.nixlore.dev>
In-Reply-To: <532473@nixpkgs.nixlore.dev>
References: <532473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532473#issuecomment-6048895283
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to use this, but I have run into a usability problem. Maybe there's already a way to do this and I just don't know about it. Before I build Wargus, I need to put a copy of Warcraft II into my Nix store. The Wargus build uses these files, but the produced Wargus closure does not depend on them. Therefore the Warcraft II files needed to build Wargus are not copied along with Wargus or kept alive by Wargus, and eventually when you try to build Wargus again you don't have Warcraft II in your Nix store and you need to go get it again.

Should Wargus have a dependency on the Warcraft II files so they are kept in the Nix store? Is there a way that this is normally handled? I don't want to check in a copy of Warcraft II into my Git repository with my .nix files.

For other similar cases, I use fixed-output derivations for extracting files from installers etc and then eg /var/lib/games/eduke32 is a symbolic link to that derivation output, providing the files for the game and keeping it alive so I don't need setup_duke_nukem_3d_1.5_28044.exe when building my system. But Wargus uses wartool and I would assume that wartool's behavior may change (although it hasn't in years) and therefore it wouldn't make sense to create a fixed output derivation for that. It's almost like you'd want to have the game files in the Nix store and run wartool during activation or when launching the game?
