From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: navidrome: Jukebox mode does not work
Date: Wed, 10 Dec 2025 01:44:13 +0000
Message-ID: <442873.c3634999431@nixpkgs.nixlore.dev>
In-Reply-To: <442873@nixpkgs.nixlore.dev>
References: <442873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442873#issuecomment-3634999431
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to private devices afaict,
[this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/navidrome.nix#L149) is where its set
and the navidrome documentation mentions this [here](https://www.navidrome.org/docs/installation/linux/#create-a-systemd-unit).

IMO this should be exposed as an option in the nixos module here, something like "enableJukebox", this could/should include mpv conditionally as well.
I'm not setup to make / test a PR for this service but it should be an easy change if anyone wants to give it a go.
