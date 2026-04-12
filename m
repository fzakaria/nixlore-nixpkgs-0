From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Sun, 12 Apr 2026 15:34:29 +0000
Message-ID: <507286.c4231826220@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4231826220
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Declarative Anki support comes in two parts that aren't always used together. This nixpkgs stuff and the Home Manager module. user_files is handled here, but the mutable home directory is handled in Home Manager.

Expanding on this, when first implementing declarative Anki support, one option would have been to have Home Manager recursively link the add-ons to the default add-ons folder instead of patching Anki to allow moving the add-ons folder into the Nix store. That would have potentially better supported mixing in imperative elements. Why I didn't do that were three similar reasons: First, it didn't seem right to add the add-ons to nixpkgs without making them usable from nixpkgs. Second, because not everyone uses Home Manager or even agrees with Home Manager's configuration methodology. Third, because NixOS is about declarative configuration. Keeping things in the store is more idiomatic and would force us to do things the NixOS way. People could always just not configure Anki declaratively if they didn't want to bother.
I still continue to think over these things due to that bother, but I also consider every add-on we get working fully declaratively a win.
