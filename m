From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] math-preview: use nodejs_24
Date: Fri, 16 Jan 2026 20:17:14 +0000
Message-ID: <480514.r3672571073@nixpkgs.nixlore.dev>
In-Reply-To: <480514@nixpkgs.nixlore.dev>
References: <480514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480514#pullrequestreview-3672571073
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested it. Unfortunately, it doesn't work:
```
TypeError: Function.prototype.apply was called on undefined, which is a undefined and not a function
    at qo (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:223175)
    at Wo (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:223015)
    at zo (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:223409)
    at $o (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:224571)
    at xu (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:226413)
    at wu (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:227391)
    at Eu (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:227999)
    at Module.<anonymous> (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:295976)
    at n (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:279589)
    at Object.<anonymous> (/nix/store/9ilzqzj3j5wj8b5wl1391rk9w2yabhs2-math-preview-5.1.1/lib/node_modules/math-preview/math-preview.js:18:20)

Node.js v22.20.0
```
~I can see what can be done, but possibly it can be removed from nixpkgs. I haven't used it in a long time, and it's been a while since the last update.~ We need to update to 5.1.2. Author remove esm: https://gitlab.com/matsievskiysv/math-preview/-/commit/24ce83f020f4105ddb3d49f466f24736fd60c29a
