From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 09:50:05 +0000
Message-ID: <507676.c4205365204@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4205365204
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing from https://github.com/NixOS/nixpkgs/pull/507740

>>> So the approach here is to keep mass-changes as mechanical and boring as possible in order to enable wide-reaching changes. Moving it could still be discussed separately, but doing all of the required changes in the same form streamlines reviews and such.

>> Well, yes, but it's really a kludge.

> I am sorry, but this sounds more like a personal preference of you and less than a practical argument? If you want to convince me to change, I'd prefer if you could engage with my argument.

It's not personal preference: sprinkling `or true`, `or null` everywhere across dozens of modules is really unpractical (it kind of reminds me of NixOS before it had the module system). It's error prone and there's also quite a bit of arbitrariness, like here, for example:
```
  ${lib.optionalString (cfg.enableIPv6 or true) "::1 localhost"}
```
if `networking.enableIPv6` is not defined can you really just assume IPv6 is configured?
