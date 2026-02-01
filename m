From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Sun, 01 Feb 2026 10:23:22 +0000
Message-ID: <485682.c3830824392@nixpkgs.nixlore.dev>
In-Reply-To: <485682@nixpkgs.nixlore.dev>
References: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682#issuecomment-3830824392
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/799ceb0d87a54388051a4e41ef33a9ba555c30b6/nixos/lib/make-options-doc/default.nix#L217-L219

Cant this just be `options = builtins.toJSON (builtins.unsafeDiscardStringContext optionsNix); passAsFile = [ "options" ];` and then you can grab `$optionsPath`? That would solve the problem, correct? Its also practically guaranteed to be faster?

---

Also, that python script does very little. Would it not be better to just filter the invisible ones and warn on missing descriptions from within nix directly instead? Then IFD would not be a concern for the json version either. Im not 100% sure why that is in python. But if its to stay in python, we can solve this problem with `passAsFile`

---

Also, if it helps, the version it was added is after `2.31.3` as I can't trigger it locally on that version but I can trigger it in my github action (which is `Nix (Determinate Nix 3.15.2) 2.33.1` at the moment because it works well on the mac runner)
