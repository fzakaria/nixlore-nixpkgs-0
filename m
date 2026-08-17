From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: enforces security in addition to just building FHS (upcoming fix in bubblewrapper)
Date: Mon, 17 Aug 2026 19:47:49 +0000
Message-ID: <546900.c5319470001@nixpkgs.nixlore.dev>
In-Reply-To: <546900@nixpkgs.nixlore.dev>
References: <546900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546900#issuecomment-5319470001
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 and @Atemu thanks. I didn't understand how that all fit together.

I did a bunch of debugging and eventually figured out there was [desktop portal issue](https://github.com/flatpak/xdg-desktop-portal/issues/1653) breaking SDL's ability to get a higher priority on newer kernels priority. That one was resolvable by backporting the associated patched until NixOS backports the upgrade to the latest version.

There is also an AMD issues whereby you can't get a higher priority GPU queue unless you have CAP_SYS_NICE. This one seems fundamentally unresolvable as long as we are using bubblewrap, so I just commented the check out in the AMD kernel module and rebuilt it. A possibly future solution might be to try launching steam via [nix-ld](https://github.com/nix-community/nix-ld).

I haven't given this a try yet though.
