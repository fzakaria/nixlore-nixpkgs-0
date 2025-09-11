From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abduco: fix version, use hash and configureFlags
Date: Thu, 11 Sep 2025 17:56:27 +0000
Message-ID: <442093.c3282080869@nixpkgs.nixlore.dev>
In-Reply-To: <442093@nixpkgs.nixlore.dev>
References: <442093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442093#issuecomment-3282080869
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add an assert for `lib.isPath` `conf`?

No, `writeText`'s second argument is a string.

https://github.com/NixOS/nixpkgs/blob/40c7c335458e1a4a0a961f684d0395ff59a9b8ac/pkgs/build-support/trivial-builders/default.nix#L167-L177

Since it's a completely optional override, I figure the use can do whatever that results in something working. If I were designing the `override` interface, I would just accept a derivation to land there, rather than going through `writeText`. But that would be a breaking change.
