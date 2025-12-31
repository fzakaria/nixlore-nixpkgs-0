From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/movim: fails to load the login page
Date: Wed, 31 Dec 2025 14:17:46 +0000
Message-ID: <474157.c3702286244@nixpkgs.nixlore.dev>
In-Reply-To: <474157@nixpkgs.nixlore.dev>
References: <474157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474157#issuecomment-3702286244
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took another look, I guess the issue lies in [tmpfiles options](https://github.com/NixOS/nixpkgs/blob/dad94396fb295611f0b842b05f4011f4050d0c43/nixos/modules/services/web-apps/movim.nix#L941-L948) not being applied on first start of the application (or before it). Doing `chmod 750` on these directories or triggering tmpfiles manually fixes this issue. Subsequent restart of `movim.service` and `movim-data-setup.service` does not override these permissions.
