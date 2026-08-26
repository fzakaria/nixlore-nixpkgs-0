From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.7.0
Date: Wed, 26 Aug 2026 15:56:57 +0000
Message-ID: <556651.c5427728303@nixpkgs.nixlore.dev>
In-Reply-To: <556651@nixpkgs.nixlore.dev>
References: <556651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556651#issuecomment-5427728303
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that. Those build failures were because upstream now has _two_ different build targets. One is the usual package itself, but a new target is the `xdgen-generator` package/binary in `$src/scripts/xdgen`. This is responsible for generating the XDG metadata like `.desktop` files, etc.

Additionally, upstream also _removed_ some of the metadata from pre-existing files in `$src/data` because that's what this new build target generates for us, so we cannot ship the XDG metadata files as-is either. I have made a workaround to package this properly.

Higher scrutnity on the workarounds (in `cosmic-app-library` and `cosmic-launcher`) would be nice.
