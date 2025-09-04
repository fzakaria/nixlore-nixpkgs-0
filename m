From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `override` function back to `buildArmTrustedFirmware` results for backward compatibility
Date: Thu, 04 Sep 2025 18:48:52 +0000
Message-ID: <440077.c3255116329@nixpkgs.nixlore.dev>
In-Reply-To: <440077@nixpkgs.nixlore.dev>
References: <440077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440077#issuecomment-3255116329
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, `overrideAttrs` is a bad interface because it exposes internal implementation details of derivations and is correspondingly fragile, hence #421201 to cut down on its in‐tree use. Explicit options exposed via `override` are public API that can have their implementation adjusted without breaking downstream consumers. `overrideAttrs` is useful for quick out‐of‐tree patching hacks, but it shouldn’t be part of our recommended public interface for generic builder functions.
> 
> cc @alyssais

Got it. Just read through the PR you linked, it's a super nuanced issue. I guess without getting too much into the weeds, the change in https://github.com/NixOS/nixpkgs/commit/1898fb4be4cc634fa60939683d05574dce436528 is helpful because it allows for (IMO) nicer composition of options going into the ATF build without having the "extraThisOrThat" parameters for every single thing wrapping some underlying mkDerivation arg. It also properly allows for the dependencies of ATF itself to be overridden with `override` instead of `overrideAttrs` (and thus in-line with the goals in the PR you linked). It's a similar story for `buildUBoot`, where the dependencies used by that function are only able to be overridden using `overrideAttrs`. With regards to this PR, I guess the only way forward is to close this and revert https://github.com/NixOS/nixpkgs/commit/1898fb4be4cc634fa60939683d05574dce436528, since it introduces eval failures for existing users of `buildArmTrustedFirmware` where `override` is also used on the resulting ATF derivation. Does that sound right?
