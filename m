From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 22:08:33 +0000
Message-ID: <487363.c3874129007@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3874129007
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that in my experience, most of these tools are too sensitive to the abc version to be changing what they recommend,

No problem, you can pin it down to the git commit:
```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.abc-src = { url = "github:berkeley-abc/abc/COMMIT_HASH"; flake = false; };
  outputs = { nixpkgs, abc-src, ... }: {
    packages.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.abc-verifier.overrideAttrs (_: { src = abc-src; });
  };
}
```

> and in some cases they even carry patches that are required (the yosys abc fork for example has patches for wasm compilation; not relevant here, but just to give you an idea.)

No problem, you don't use it.

> I agree it is annoying, but hardware synthesis tools are the kind of tools where you want to minimize risk for users. We should rely on the version the developers want unless they think otherwise, IMO.

And the developer pinning the version in his flake is much better than having three different versions of abc in two repositories. Am I missing something?
