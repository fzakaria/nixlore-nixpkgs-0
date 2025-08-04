From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Mon, 04 Aug 2025 20:15:57 +0000
Message-ID: <430490.c3152215690@nixpkgs.nixlore.dev>
In-Reply-To: <430490@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#issuecomment-3152215690
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if there is no serious complaint with the structure of this modular service i will go ahead and merge this in a few days ... keeping a few things in mind:
- this service isn't included in nixos so there is no incurred evaluation cost unless a user opts into importing it
- modular services are *highly* experimental... and i will emphasize again, entirely opt in
- anyone should feel empowered to revert this if it somehow magically causes problems... though again, it cannot :)

notes for @roberth and anyone else who cares about modular services:
- it was really easy to write the general module! :rocket:
- it was really easy to make platform specific tweaks as needed
- `php-fpm` was an interesting choice because the nixos module is a "multi" type module... the modular service is a big improvement so i am really liking this so far :heart_eyes:
- i wish i had an abstracted interface to `tmpfiles`... :thinking: there are [several](https://github.com/eweOS/pawprint) [basic](https://github.com/troglobit/finit/blob/master/src/tmpfiles.c) [implementations](https://github.com/nixos-bsd/mini-tmpfiles) around... but then again, maybe it isn't standardized enough accept as an interface yet
