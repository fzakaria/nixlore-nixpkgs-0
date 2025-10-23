From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.customisation.makeOverridable: lose `override` after `<scope>.overrideScope` overriding
Date: Thu, 23 Oct 2025 15:32:33 +0000
Message-ID: <447012.c3437673484@nixpkgs.nixlore.dev>
In-Reply-To: <447012@nixpkgs.nixlore.dev>
References: <447012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447012#issuecomment-3437673484
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been thinking about something along the lines of the “single fixpoint” idea from https://github.com/NixOS/nixpkgs/issues/273815 as applied more generally to `.override`/`.overrideAttrs`/`.overrideScope` (whereas that issue only considers `stdenv.mkDerivation`), to give s a single consistent override/overlay interface that handles all these layers in a unified manner, is clearer about what counts as public vs. private API (`.override` currently mixes intended‐as‐public flags and dependency injection interfaces with what is essentially monkey‐patching), and is more flexible (keeping `.override` interfaces stable is awkward right now and its lack of clear namespacing is unfortunate, and `callPackage` clobbers `.override` in ways that can be somewhat unfortunate).

This is also relevant to moving overrides into `pkgs/by-name` and for https://github.com/NixOS/nixpkgs/pull/442066.

Unfortunately these thoughts are somewhat half‐formed right now, although I have hacked on a bunch of test files trying to work out what things should look like :) I hope you don’t mind me picking your brain about this, and let me know if there’s a more appropriate issue I should be doing it on.

AIUI, you would prefer things like `.overridePythonAttrs` to not exist, in favour of every attribute being passed down to `stdenv.mkDerivation` so that `.overrideAttrs` can be used directly, right? And presumably similarly about the Haskell package set’s `mkDerivation`, which rather unfortunately exposes something `.overrideAttrs`‐shaped as `.override` right now.

I’m wondering how this extends to `.overrideScope` in your view, though; scopes aren’t derivations, but they *are* fixed points, so I suppose they could have an `.overrideAttrs` all the same? (With structured aliases, it is quite desirable to have a distinction between the “scope member definitions” and the “realized scope definitions”, as the final form of an alias may be a bare `throw`, so the equivalent of `finalAttrs.finalPackage` would be quite nice to have.)

(Other interesting cases are things like `fetchFromGitHub` and various generic builders for multiple variants of a single package – which have `.override`s that are somewhat `.overrideAttrs`-y, and yet also have quite high‐level interfaces that feel distinct from ones that allow you to put whatever you want into any phase. Deciding what counts as public vs. private override API outside of the context of a concrete package seems difficult.)
