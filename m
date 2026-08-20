From: "MysaaJava" <MysaaJava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to add a package for Archipelago version of sm64ex
Date: Thu, 20 Aug 2026 22:09:29 +0000
Message-ID: <554833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554833
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I want to add the fork of sm64ex by N00byKing that adds bindings with an [Archipelago](https://archipelago.gg) Server, with library [APCpp](https://github.com/N00byKing/APCpp). Here are the [original instructions for building it](https://archipelago.gg/tutorial/Super%20Mario%2064/setup_en)

I managed to do this by copying the derivation for sm64ex. You can find a working version on [my nixpkgs fork](https://github.com/MysaaJava/nixpkgs/blob/sm64ap/pkgs/by-name/sm/sm64ap/package.nix), branch `sm64ap`.

I first did it as a new package `sm64ap`, but in the end, a lot of code is duplicated between `sm64ex/package.nix` and `sm64ap/package.nix`.

I see multiple ways of doing it :

- Keep duplication (as it is)
- Add an option to sm64ex packages `archipelagoBinding ? false`
- Add an option and add a package in top-level that does a callPackage with `{archipelagoBinding = true;}`
- Make sm64ap an overrideAttrs of sm64ex

Which is better ? Once we've decided which way is better, i'll implement it and make a pr to nixpkgs.

@qubitnano, you seem to be the maintainer of sm64ex, what do you think ?

(And sorry, i'm quite new to nixpkgs contributions, i don't understand all the workflow, i hope asking in an issue is the right way to do, please tell me otherwise)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554833
