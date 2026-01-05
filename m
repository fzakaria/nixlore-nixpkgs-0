From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined.nix: use 'lib' independent of 'currentSystem'
Date: Mon, 05 Jan 2026 15:05:43 +0000
Message-ID: <477127.c3710810856@nixpkgs.nixlore.dev>
In-Reply-To: <477127@nixpkgs.nixlore.dev>
References: <477127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477127#issuecomment-3710810856
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I'm out of my comfort zone here as well and I'm not *entirely* sure, but you can see the problem with:

    nix eval git+https://codeberg.org/raboof/nixos-iso-flake?rev=560cb556459d5ab04adbdab47cefbeedfc93e365#graphical-iso.drvPath

And observe this change fixes it with:

    nix eval git+https://codeberg.org/raboof/nixos-iso-flake?rev=560cb556459d5ab04adbdab47cefbeedfc93e365#graphical-iso.drvPath --override-input nixpkgs github:raboof/nixpkgs?ref=nixos-release-combined-lib
