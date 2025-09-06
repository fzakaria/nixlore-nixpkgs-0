From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: 0.3.0-beta.1 -> 0.4.0-beta.1, matrix-hookshot: 7.0.0 -> 7.1.0
Date: Sat, 06 Sep 2025 20:21:27 +0000
Message-ID: <440406.c3263183673@nixpkgs.nixlore.dev>
In-Reply-To: <440406@nixpkgs.nixlore.dev>
References: <440406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440406#issuecomment-3263183673
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The version of matrix-sdk-crypto-nodejs should also be bumped for this. Nixpkgs is on 0.3.0-beta1, but this now depends (indirectly) on 0.4.0-beta1: https://github.com/element-hq/matrix-bot-sdk/blob/main/package.json#L58

Updated that now too. Should be fine as only a handful packages depend on it:
- `mjolnir`: already uses `@vector-im/matrix-bot-sdk 0.7.1` too, so depends on matrix-sdk-crypto-nodejs 0.4.0-beta.1 too, builds fine, tests currently broken/depending on https://github.com/NixOS/nixpkgs/pull/410414
- `draupnir`: already uses `@vector-im/matrix-bot-sdk 0.7.1` too, so depends on matrix-sdk-crypto-nodejs 0.4.0-beta.1 too, builds fine, tests run through
- `matrix-appservice-discord`: builds fine, did only test-run the executable 
- `matrix-appservice-irc`: builds fine, tests run through
- `matrix-appservice-slack`: marked as broken, as it needs nodejs 18.x
