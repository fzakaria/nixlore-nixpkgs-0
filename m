From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 19:35:38 +0000
Message-ID: <509610.r4353306054@nixpkgs.nixlore.dev>
In-Reply-To: <509610@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#pullrequestreview-4353306054
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest adding stricter typing (or at least better docs), for example in my module: https://git.bartoostveen.nl/bart/infra/src/commit/d0552d5e6b5bdd4b9dcc9e6a43bd7e8add76af18/modules/infra/autokuma.nix#L51 and https://git.bartoostveen.nl/bart/infra/src/commit/d0552d5e6b5bdd4b9dcc9e6a43bd7e8add76af18/modules/infra/autokuma.nix#L295 (this module is a bit messy as it evolved, but the option types are pretty clear I think). We should still allow allow other attributes to be set, as the module might not keep up with the configuration scheme changes upstream, but we should at least provide proper guidance, let alone the fact that seeing the activity on Autokuma there might not be any significant configuration scheme changes.

We might want to document how to pass a password through a non-world-readable file as well, as the `password` option does not provide context on how to do that, see: https://git.bartoostveen.nl/bart/infra/src/commit/d0552d5e6b5bdd4b9dcc9e6a43bd7e8add76af18/modules/infra/autokuma.nix#L136.

If I can be of any help here, please let me know, I'd be glad to maintain this module as well.
