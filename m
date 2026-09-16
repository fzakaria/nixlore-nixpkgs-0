From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/librechat: set explicit database name in default MONGO_URI
Date: Wed, 16 Sep 2026 01:11:51 +0000
Message-ID: <563584.r5217457128@nixpkgs.nixlore.dev>
In-Reply-To: <563584@nixpkgs.nixlore.dev>
References: <563584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563584#pullrequestreview-5217457128
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As mentioned in the review comment, I think switching to something like:
```nix
{
  services.librechat.localDB.enable = true;
  services.librechat.localDB.name = "LibreChat";
}
```
would be preferable. Note that you also need to 1. make `localDB.enable` default to `enableLocalDb`'s value, 2. warn on using `enableLocalDb` to switch to using `localDB.enable` as if this change is made, we will eventually deprecate `enableLocalDb`, and 3. default `localDB.name` to "test" to avoid breaking changes.
