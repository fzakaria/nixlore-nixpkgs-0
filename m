From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailspring: no longer includes Mailspring.desktop
Date: Mon, 06 Jul 2026 23:29:31 +0000
Message-ID: <538021.c4898546735@nixpkgs.nixlore.dev>
In-Reply-To: <538021@nixpkgs.nixlore.dev>
References: <538021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538021#issuecomment-4898546735
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened #539093, which adds the `.desktop` file for linux and wraps the `.app` for darwin (fixing a previously reported issue where mailspring would display as "Electron" on darwin). 

Instead of using `substituteInPlace`, which I was worried would fail the build if the template is tweaked, I opted to patch out the direct calls in `app/build/build.js` to `mkdeb` and `mkrpm` so the upstream script builds the desktop file for us.
