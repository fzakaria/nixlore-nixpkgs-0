From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: Fix registration token generation
Date: Sun, 30 Nov 2025 17:07:59 +0000
Message-ID: <451500.c3592854577@nixpkgs.nixlore.dev>
In-Reply-To: <451500@nixpkgs.nixlore.dev>
References: <451500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451500#issuecomment-3592854577
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I so desperately need to refactor this module, its a fucking mess to work on

Unfortunately still no registration token is generated. In an empty container I get this:
```
Nov 30 17:42:49 lab mautrix-discord-registration-start[189]: There are tokens in the config: true
```
But I think this should be `false`.
And currently `config.yaml` now contains `This value is generated when generating the registration` without quotation marks for `as_token` and `hs_token`, which looks wrong.
 
If I understand the overall logic correctly then if `config.yaml` contains the same string as `default_token` for `as_token` and `hs_token`, then `config_has_tokens` should be `false`, correct?
