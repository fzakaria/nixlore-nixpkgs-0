From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] optiland: init at 0.6.0
Date: Mon, 13 Apr 2026 11:34:41 +0000
Message-ID: <509199.c4236056111@nixpkgs.nixlore.dev>
In-Reply-To: <509199@nixpkgs.nixlore.dev>
References: <509199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509199#issuecomment-4236056111
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without knowing anything about the project itself: `withOptionalComponents` feels a bit too generalized for me if there are only two possible components. In general I don't like strings much since the discoverability of valid values is not great - if we could have a list of some sum type that would feel different.

In this case I would probably drop the full customization completely and use your second alternative and explicitly override `dependencies` to add `python3.pkgs.optiland.passthru.optional-dependencies.{gui, torch}` inside the top-level application.
