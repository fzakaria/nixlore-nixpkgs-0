From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nh: Add options for specific flakes
Date: Wed, 03 Sep 2025 08:11:51 +0000
Message-ID: <429190.c3248160099@nixpkgs.nixlore.dev>
In-Reply-To: <429190@nixpkgs.nixlore.dev>
References: <429190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429190#issuecomment-3248160099
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was recently thinking about how to handle `flake` etc. options in the NixOS module. After some thought, I think I agree with @niklaskorz; the platform specific variables should be handled by the respective platform-specific module system, such as nix-darwin or home-manager.

`NH_FLAKE` has a lower priority than `NH_{OS,HOME,DARWIN]_FLAKE` so setting those in any system will correctly override the value of `NH_FLAKE`. Keep in mind, those variables were introduced more or less in order to allow ad-hoc overrides for `NH_FLAKE`.
