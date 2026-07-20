From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Mon, 20 Jul 2026 14:34:50 +0000
Message-ID: <542443.rc3615081640@nixpkgs.nixlore.dev>
In-Reply-To: <542443.r4735846303@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.r4735846303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3615081640
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/functions.nix b/pkgs/by-name/ka/kalamine/functions.nix

Could you please separate each of this builders out to their own file (for readability)

Then I'd also recommend using `extendMkDerivation` so that these derivation builders are well-integrated with the override system (and allows users to use finalAttrs). If you need some guidance there are some examples around like 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ty/typst/build-universe-package.nix
https://github.com/NixOS/nixpkgs/blob/99e56268e4f5fc8dd978ccc3d0f5929bc2d42939/pkgs/by-name/id/idris2/mkPrelude.nix

It's good that you did things like unconditionally enable strictDeps and structuredAttrs! 

If you need help you can DM me on Matrix as well.
