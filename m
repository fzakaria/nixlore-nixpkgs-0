From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Fri, 20 Feb 2026 10:58:34 +0000
Message-ID: <489388.c3933082675@nixpkgs.nixlore.dev>
In-Reply-To: <489388@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#issuecomment-3933082675
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, after doing some research and testing today, I think the best option for minimising code duplication is to create a tdarr tool in `pkgs/tools/misc/tdarr`. That will have the scaffolding of the basic package, then we can have node and server derivations that only declare the name, hashes, and anything else that might be minorly different between the two packages.

On top of that I'm looking at updating the two update-hashes scripts into one big script that fetches and updates both packages at once (given they update at the same time and are always listed under the same version). I think I've got it to conform to how r-ryantm works so it should be able to auto update in the event I am not around, or no-one else manually updates it.

I'll post the working concept in a moment
