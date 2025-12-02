From: "DJManas" <DJManas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Tue, 02 Dec 2025 11:20:12 +0000
Message-ID: <464965.c3601526968@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3601526968
X-GitHub-Login: DJManas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main difference between webkitgtk 4.0 and 4.1 is the libsoup dependency. The former depends on the insecure 2.4 version and the latter on the maintained 3.x version. IIRC, we can't just replace libsoup as well, because other things depend on it as well (not sure anymore). I did try with 4.1, I believe, and was not able to make it work. I do think this requires upstream changes to work with 4.1.

Ah I see... :-( I see it too simple.

I did this, created /etc/nixos/overlays/dj

Inside I got [this](https://github.com/DJManas/djNixOS). I had downloaded the official citrix package from nix packages and created the citrix-simple.nix. In home manager I include it:

nixpkgs.overlays = import /etc/nixos/overlays/dj;

Then I simply add home.packages = with pkgs; [ citrix_workspace ];

And it works, so I had thought it would be simple on project level as well, but to be honest I am only nix beginner so far. NixOS simply blew my mind so I had switched all my computers to it and I am still learning how to do things properly, but want to keep my laptop in production state for my customers.
