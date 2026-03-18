From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh-unwrapped: fix postInstall cleanup
Date: Wed, 18 Mar 2026 15:18:28 +0000
Message-ID: <500839.c4083374769@nixpkgs.nixlore.dev>
In-Reply-To: <500839@nixpkgs.nixlore.dev>
References: <500839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500839#issuecomment-4083374769
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream package uses canExecute which appears to be strictly weaker than emulatorAvailable + emulator (which simply becomes `exec` in the case canExecute is true) https://github.com/NixOS/nixpkgs/blob/13993f4b5cc0be94fc5cc495e80f33d0bc9f495c/lib/systems/default.nix#L376-L400

it looks like in the 4.2.0 -> 4.3.0 upgrade #494893 mostly copied over the upstream package.nix, but didn't notice the canExecute vs emulatorAvailable difference (originally added in #400493) so they dropped the `emulator` usage
