From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Fri, 02 Oct 2026 23:42:24 +0000
Message-ID: <541612.c5963201175@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-5963201175
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood, done! There's now one nixos test, and it gets passed a different version of the package via `runTest` in `nixos/tests/all-tests.nix`.

I still condition one subtest on the version (hitting the `/api/v3/system/status` endpoint). v2 doesn't accept the standard servarr environment variables for declaring the api key, and I didn't want to mess with parsing the `config.xml` for the runtime-generated api key.

Otherwise, the single test file runs identically on both versions, so v2 gains an extra `/ping` endpoint check.
