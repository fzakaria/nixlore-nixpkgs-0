From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Mon, 01 Dec 2025 10:00:36 +0000
Message-ID: <462034.c3595651141@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-3595651141
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 5% increase in memory usage seems pretty steep. Any idea where it is coming from? CPU time is not that big of a concern all things considered, but hiking memory usage is quite prohibitive.

I suppose it comes from an increased layer of extension.

The previous `fetchFromGitHub` adds only one extension on top of `fetchgit` and `fetchzip`. `fetchgit` is based directly on `stdenvNoCC.mkDerivaton`, and `fetchzip` is based on `fetchurl` and then `stdenvNoCC.mkDerivation`.

With `fetchFromGitProvider`, there are now two extensions on top of `fetchgit` and `fetchzip` (one from `fetchFromGitHub` and another from `fetchFromGitProvider`).

Given that attribute keys are strict in the Nix language, `attrsA // attrsB` will have to allocate twice the size of `attrsA` keys and twice the size of `attrsB` keys.
The extend-with-exclusion operations used by `lib.extendMkDerivation` implies that we need to allocate another space for the filtered attributes. Considering a three-extension constructor, here is the space to be allocated:

| | args | newArgsA | newArgsB | newArgsC |
|-|-|-|-|-|
| (before) | 1 |
| extensionA | 2 (filtered) | 2 |
| extensionB | 2 (filtered) | 2 (filtered) | 2 |
| extensionC | 2 (filtered) | 2 (filtered) | 2 (filtered) | 2 |

Pinging Nix Language experts @infinisil @roberth for feedback.
