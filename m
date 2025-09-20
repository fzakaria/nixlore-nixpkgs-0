From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 16:34:20 +0000
Message-ID: <444420.c3315091817@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3315091817
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we were ever to go about "formalizing" the override interface, I think we should make it so that only `with*` style flags are considered stable, everything else is fair game at being changed at any time, based on the derivations needs.

In that sense, for a package needing any JDK, we do:

```
{
  lib,
  stdenv,
  fetchFromGitHub,

  openjdk21,

  # Stable API
  withJDK ? openjdk21
}:
stdenv.mkDerivation { ... }
```

This is also nice at formalizing an expected way to override certain things, so that consumers dont have to change their attributes name based on whatever the derivation is doing.

Then further along with this, any changes that change the `openjdk21` part should no longer be blocking issues, since they aren't the intended area to override things anyways. A `with*` flag explicitly indicates to the consumer that changing things around is acceptable, from this entrypoint. If it's not there, then an override is using internal details, and we don't honour stability for them.
