From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `override` function back to `buildArmTrustedFirmware` results for backward compatibility
Date: Thu, 04 Sep 2025 12:51:20 +0000
Message-ID: <440077.c3253555308@nixpkgs.nixlore.dev>
In-Reply-To: <440077@nixpkgs.nixlore.dev>
References: <440077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440077#issuecomment-3253555308
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > with an eval warning encouraging users to switch to the more extensible `overrideAttrs` for ATF related build parameters.
> 
> This seems like a step in the wrong direction, from defined public API to monkey-patching internals. I would prefer to go the other way, as someone with an out-of-tree TF-A package.

The other way, as in use overrideAttrs? If so, I agree 100%, however the original commit I made broke eval on atf derivations that used `override`. This change is intended to provide backward compat for some amount of time, with the goal of removing override for the custom atf args altogether in favor of overrideAttrs
