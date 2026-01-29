From: "skultix" <skultix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equicord: 2026-01-19 -> 2026-02-16
Date: Thu, 29 Jan 2026 03:53:49 +0000
Message-ID: <483768.c3815335871@nixpkgs.nixlore.dev>
In-Reply-To: <483768@nixpkgs.nixlore.dev>
References: <483768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483768#issuecomment-3815335871
X-GitHub-Login: skultix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update fixes the `discord.override { withEquicord = true; }` attribute, as Equicord doesn't load on the current `2026-01-19` version from nixpkgs. Tested locally with
```nix
equicord-upd = (pkgs.equicord.overrideAttrs (oldAttrs: {
	version = "2026-01-25";
	src = pkgs.fetchFromGitHub {
		owner = "Equicord";
		repo = "Equicord";
		tag = "2026-01-25";
		hash = "sha256-z6gyh7dNoUz3wVIC1hmpG2SYstgImRQ9CjgqU/iU4do=";
	};
}));
```
