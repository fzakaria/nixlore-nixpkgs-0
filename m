From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starsector: discussion about settings.json
Date: Wed, 11 Feb 2026 13:56:10 +0000
Message-ID: <486751.c3884595911@nixpkgs.nixlore.dev>
In-Reply-To: <486751@nixpkgs.nixlore.dev>
References: <486751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486751#issuecomment-3884595911
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be done entirely in Nix, but I wouldn't recommend it. Nix isn't a good language to write parsers with, so you're better off doing something similar to the yaml and toml formats in formats.nix, which uses a derivation with remarshal to parse them. The difficult thing then will just be writing a translator in whatever language that can convert the output of toPretty to starsector json.
