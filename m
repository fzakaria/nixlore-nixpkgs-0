From: "zenware" <zenware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libretro.{citra,dolphin,thepowdertoy,tic80}: fix build
Date: Fri, 10 Oct 2025 14:22:45 +0000
Message-ID: <450251.c3390434665@nixpkgs.nixlore.dev>
In-Reply-To: <450251@nixpkgs.nixlore.dev>
References: <450251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450251#issuecomment-3390434665
X-GitHub-Login: zenware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a patch version of this fix I was just about to PR before I saw this came through which I've also tested that citra, dolphin, pcsx2 actually work for _some use-cases_.

https://github.com/NixOS/nixpkgs/commit/eb0cb57f938ad1d35c8e4dfe5ceadce3b8bbcefb
Wondering if it's worth pursuing the patch-based fix or not, do you have any thoughts on that @thiagokokada ?

I also considered trying to upstream some changes, but in almost all cases the code is vendored and hasn't been touched for a long time because why would it if it's mature emulator code that builds and works. OR the vendored code has diverged from a maintained upstream for reasons that make sense in the context of libretro. -- That has had me wondering if raising the `cmake_minimum_required` is even a good idea for this specific sort of situation, we're creating a scenario where some of the CMake policies in this mature code will eventually be unsupported and require more patches on the nixpkgs side, or on the otherwise untouched for 5-10+yrs upstream.
