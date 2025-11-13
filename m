From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Thu, 13 Nov 2025 19:16:29 +0000
Message-ID: <457987.r3461244477@nixpkgs.nixlore.dev>
In-Reply-To: <457987@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#pullrequestreview-3461244477
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs to be more careful about how it handles the conflict between jellyfin wanting to manage settings and NixOS wanting to manage the same settings.

- The old `encoding.xml` shouldn't just be deleted. Either make it clear (ex: cfg option `overwriteHardwareXml`) or make a backup copy of the old file
- The tradeoffs should be documented: Either changing settings from jellyfin won't work anymore, or they will work until the next restart (which is it?)

and don't forget to `nix fmt` so the CI is happy
