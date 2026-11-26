From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: 0.18 -> 0.19
Date: Thu, 26 Nov 2026 09:45:06 +0000
Message-ID: <592947.r6071783339@nixpkgs.nixlore.dev>
In-Reply-To: <592947@nixpkgs.nixlore.dev>
References: <592947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592947#pullrequestreview-6071783339
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built on `aarch64-darwin`.
opening the app gives me:  "yubiswitch.app is damaged and can't be opened"

https://github.com/user-attachments/assets/d2c3cc64-399e-40a1-80d7-9da93f7c717a

I tested with adding ` dontFixup = true;`
```
nix-build -E 'with import ./. {}; yubiswitch.overrideAttrs { dontFixup = true; }'
```
=> the signature verifies and the app launches.

It's probably the same on `0.18`, **so it isn't a regression from this bump**, but would it be good to fix here?
