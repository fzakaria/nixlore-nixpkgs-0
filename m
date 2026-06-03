From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/weblate: local ssh wrapper points to store path of ssh binary
Date: Wed, 03 Jun 2026 06:47:45 +0000
Message-ID: <437065.c4609800157@nixpkgs.nixlore.dev>
In-Reply-To: <437065@nixpkgs.nixlore.dev>
References: <437065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437065#issuecomment-4609800157
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I at least now know that it has been moved into the weblate cache directory by https://github.com/WeblateOrg/weblate/pull/18885, which is why I couldn't find it at its old location. The wrapper itself is generated here: https://github.com/nijel/weblate/blob/main/weblate/vcs/ssh.py

I think we might be able to run a custom Python script as service preStart to re-generate the wrapper with the current SSH location in the nix store, I'll have a try at it.
