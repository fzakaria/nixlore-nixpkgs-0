From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: pin to Node.js 22
Date: Thu, 01 Jan 2026 18:36:52 +0000
Message-ID: <475956.c3703983098@nixpkgs.nixlore.dev>
In-Reply-To: <475956@nixpkgs.nixlore.dev>
References: <475956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475956#issuecomment-3703983098
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basic research says better-sqlite3>9 makes no sense as upstream calls for 7.x?

See https://github.com/the-draupnir-project/Draupnir/blob/7ef871d3c70cb3b0bab88264ad15d108798e09ed/package.json#L58

I think you might have looked at `@types/better-sqlite3` in the `package.json` file, which is indeed 7.x.x.

Either way, checking [hydra logs](https://hydra.nixos.org/build/316953776) reveals that better-sqlite3's native code is failing to build here. Note that the library in question had multiple major releases since 9.x.x, so upgrading it might be a non trivial, but still something upstream should consider.

The reason for this build failure is [the recent bump from Node.js 22 to 24](https://github.com/NixOS/nixpkgs/pull/462407) for the default `nodejs` alias.
