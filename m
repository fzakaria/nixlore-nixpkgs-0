From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimevr: 0.16.3 -> 0.17.0
Date: Fri, 28 Nov 2025 20:54:32 +0000
Message-ID: <465079.r3519999767@nixpkgs.nixlore.dev>
In-Reply-To: <465079@nixpkgs.nixlore.dev>
References: <465079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465079#pullrequestreview-3519999767
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```nix
(replaceVars ./gui-no-git.patch {
      version = src.rev;
})
```
needs to use `src.tag`. The version shows up as "refs/tags/v0.17.0" right now.

```nix
(replaceVars ./no-grgit.patch {
      inherit (finalAttrs) version;
})
```
in `slimevr-server/package.nix` could also use it.

> Seems like the update bot fails because of Jitpack timing out...  I'm also thinking they just rate-limiting the host that @r-ryantm uses.

In [this](https://nixpkgs-update-logs.nix-community.org/slimevr/2025-11-18.log) log it was a `500` error, so maybe the limiting is more likely.
