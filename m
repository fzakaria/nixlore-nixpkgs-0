From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] optiland: init at 0.6.0
Date: Mon, 13 Apr 2026 07:52:34 +0000
Message-ID: <509199.c4234709542@nixpkgs.nixlore.dev>
In-Reply-To: <509199@nixpkgs.nixlore.dev>
References: <509199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509199#issuecomment-4234709542
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SFrijters. I was mostly wondering, what did you think of the `withOptionalComponents` design choice? Is it to generalizing? Other alternatives I've considered:

- Use a `withGui` and `withTorch` arguments.
- Make the top-level `optiland` attribute be a `python3.withPackages` environment, that will use `python3.pkgs.optiland` as is, and add the `python3.pkgs.optiland.passthru.optional-dependencies` attributes as needed.

What do you think? Currently, the `optiland` and `python3.pkgs.optiland` are two different derivations due to the additional `dependencies` added to the former.
