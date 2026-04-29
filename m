From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: warn to drop in the future
Date: Wed, 29 Apr 2026 21:15:33 +0000
Message-ID: <477665.c4347563939@nixpkgs.nixlore.dev>
In-Reply-To: <477665@nixpkgs.nixlore.dev>
References: <477665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477665#issuecomment-4347563939
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wow I didn't realize it was that bad. I killed the update and pinned my nixpkgs to [94c8343](https://github.com/NixOS/nixpkgs/commit/94c83432d4b180137280b020653582a5dab1b708) (the commit before this change) after only a few minutes once I realized what it was trying to do.
> 
> Side note, but what tool are you using to get that output? That looks quite nice.

The tool is [nix-output-monitor](https://github.com/maralorn/nix-output-monitor)
For reference this build pictured is happening on an i7-5600U with qemu-user, which is why its extra slow. I tried building on my server which is a Ryzen 5 1600 and the compiler eventually segfaulted, although I suspect it may have just been some resource contention issue. Trying again on the Ryzen with `--cores 1` to see if it helps.

 Edit: build completed fine on the ryzen with 1 core after about a day. The i7 took just under 3 days to compile with all 4 cores.
