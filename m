From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2026-01-15 -> 2026-08-10
Date: Wed, 30 Sep 2026 13:35:20 +0000
Message-ID: <568661.c5912395005@nixpkgs.nixlore.dev>
In-Reply-To: <568661@nixpkgs.nixlore.dev>
References: <568661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568661#issuecomment-5912395005
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updating the hash is still missing or is it done automatically?

Did you use the update script (`pkgs/by-name/er/erlang-language-platform/update.sh`)?  In its current state, it looks like this just increments the version string.  In the example build I ran, it starts looking for some `28.X` release in `hashes.json`, finds the `28` one, and then downloads the source for that one from the cache, even though `28` isn't a version served by [the release in question](https://github.com/WhatsApp/erlang-language-platform/releases/tag/2026-08-10).  Running the update script should fix this.
