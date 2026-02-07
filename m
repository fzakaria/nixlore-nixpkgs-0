From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 18:58:14 +0000
Message-ID: <487045.c3865101981@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3865101981
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, from my testing it seems this is the only way to do it. Trying to load it in via LD_PRELOAD causes it to not find the CreateSimpleProcess function.
What it now does is symlink the bootstrapper library into the place of libXtst.so.6, which makes steam load it automatically
The symlink gets removed if steam is launched with programs.steam.millennium.enable = false
