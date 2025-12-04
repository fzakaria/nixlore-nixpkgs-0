From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: updated libxml2 to libxml2_13, for reapack compatibility
Date: Thu, 04 Dec 2025 03:10:56 +0000
Message-ID: <467677.c3609853075@nixpkgs.nixlore.dev>
In-Reply-To: <467677@nixpkgs.nixlore.dev>
References: <467677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467677#issuecomment-3609853075
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm the maintainer for our reapack package, looks like the `dlopen() failed` error only occurs with the prebuilt versions from the reapack website.

I'm using 25.11 stable on x86_64 linux and the reapack from my package `reaper-reapack-extension` still seems to function, I haven't had any issues with it yet, at least. Since we only use prebuilt reapack sources for darwin, and the reaper package doesn't pull in libxml2 for the darwin build, I *think* we should be safe as far as users of the nix-packaged reapack. (do let me know if this isn't the case, but https://github.com/cfillion/reapack/issues/94#issuecomment-2867643099 leads me to believe this is true as well)

I'm just thinking out loud here but I wonder if we'd be better off just waiting for a fix on the upstream side to support updated libxml2, pending timing. (I'm not sure what the maintainers of the reaper package think of that)
