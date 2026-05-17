From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: blurry when used with native resolution
Date: Sun, 17 May 2026 13:25:49 +0000
Message-ID: <521103.c4470808231@nixpkgs.nixlore.dev>
In-Reply-To: <521103@nixpkgs.nixlore.dev>
References: <521103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521103#issuecomment-4470808231
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested the PR, but I have been patching gamescope to use `-fno-fast-math` for some time, and it works fine in my case. If you want to patch gamescope to try this yourself, you can override gamescope like so:
```nix
gamescope = prev.gamescope.overrideAttrs (oldAttrs: {
  NIX_CFLAGS_COMPILE = (oldAttrs.NIX_CFLAGS_COMPILE or [ ]) ++ [ "-fno-fast-math" ];
});
```

I'm not sure what we should do on nixpkgs' side, it would be better if it was fixed upstream, but there isn't much activity upstream concerning this issue.
