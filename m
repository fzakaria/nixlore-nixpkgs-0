From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml-c4: drop
Date: Sun, 29 Nov 2026 17:09:44 +0000
Message-ID: <594974.c7259471720@nixpkgs.nixlore.dev>
In-Reply-To: <594974@nixpkgs.nixlore.dev>
References: <594974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594974#issuecomment-7259471720
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed thanks!

Looks like plantuml's stdlib has shipped C4-PlantUML since 1.2018.14 ([stdlib/c4](https://github.com/plantuml/plantuml/tree/master/src/main/resources/stdlib/c4)) along with the tupadr3 sprites, so dropping this package is fine IMHO.

It still has a few users though ([GitHub search](https://github.com/search?q=lang%3Anix+plantuml-c4&type=code)), and some relative includes might break (like `!include C4_Container.puml`, which should become `!include <C4/C4_Container>`), so maybe we should mention this in a throw in `aliases.nix`.
