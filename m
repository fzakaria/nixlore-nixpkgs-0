From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/airsonic: fix user setting
Date: Fri, 27 Nov 2026 22:36:28 +0000
Message-ID: <593401.rc4724145220@nixpkgs.nixlore.dev>
In-Reply-To: <593401.patch.a0efac77c2b7@nixpkgs.nixlore.dev>
References: <593401@nixpkgs.nixlore.dev> <593401.patch.a0efac77c2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593401#discussion_r4724145220
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix

```suggestion
users.users.${cfg.user} = {
  description = "Airsonic service user";
  group = "airsonic";
```

I really don't want to force you to make a more complicated change but while we are at it, this additional fix might make it more intuitive for the users to override user parameters. And I think this is the pattern that is used most over nixpkgs.

If we don't do this, strange things happen if a user writes something like this, it wont really merge together properly.
```
services.airsonic = {
  enable = true;
  user = "abc";
};
users.users.abc = { };
```
This won't even evaluate.

Edit: I don't know why the suggestion looks that way but the idea was to use `${cfg.user}` and remove `name = ${cfg.user};` line. I f you feel like this is too much just tell I could always make another PR in addition to this one.
