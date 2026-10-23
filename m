From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs.config: fix broken `nixpkgs.overlays` example
Date: Fri, 23 Oct 2026 21:21:48 +0000
Message-ID: <577986.r5634579117@nixpkgs.nixlore.dev>
In-Reply-To: <577986@nixpkgs.nixlore.dev>
References: <577986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577986#pullrequestreview-5634579117
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Until recently, for a project I was overriding the default PHP version, which impacted a handful of packages. Is that maybe an example of what you're looking for? I guess you could use any language or framework for a similar effect. This was the overlay:

```nix
final: prev: {
  php = prev.php85.buildEnv {
    extensions = { enabled, all }: enabled;
  };
}
```
But the samba example is already better than the broken openssh one.

Reviewed-by: trespaul <trespaul@users.noreply.github.com>
