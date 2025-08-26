From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/weblate: local ssh wrapper points to store path of ssh binary
Date: Tue, 26 Aug 2025 13:55:44 +0000
Message-ID: <437065.c3224284614@nixpkgs.nixlore.dev>
In-Reply-To: <437065@nixpkgs.nixlore.dev>
References: <437065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437065#issuecomment-3224284614
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just set it to `ssh` (or `scp`). Maybe just checking for the case when the path starts with `/nix/store` would be enough and upstream might be convinced that this doesn't break anything else.

Unfortunately this results in an infinite recursion as the wrapper itself is added to PATH by weblate at runtime apparently (I've tried that and then settled for the profile path).
