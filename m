From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automake: 1.18.1 -> 1.19
Date: Thu, 10 Sep 2026 15:14:34 +0000
Message-ID: <561937.c5620972213@nixpkgs.nixlore.dev>
In-Reply-To: <561937@nixpkgs.nixlore.dev>
References: <561937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561937#issuecomment-5620972213
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sigh. nixpkgs-vet doesn't like that this isn't in by-name, but it isn't _really_ new and to be outside we'd need to duplicate setup-hook.sh between automake116x and automake119x. maybe we could just ignore the ratchet? or we could move both to by-name and eat the (small) duplicated file. i'll defer to others, though i think this is an ignorable case.

I think something like this should work:

```nix
# On automake116x
{
  automake119x,
  ...
}:
stdenv.mkDerivation (finalAttrs: {
  inherit (automake119x) setupHook;
})
```
