From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dusklight: 2.0.2 -> 2.0.3
Date: Thu, 05 Nov 2026 00:02:14 +0000
Message-ID: <581529.c6645668911@nixpkgs.nixlore.dev>
In-Reply-To: <581529@nixpkgs.nixlore.dev>
References: <581529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581529#issuecomment-6645668911
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would that be the right approach here? If so, should I just manually include this one dependency or generate it somehow?

Something like this should fix it. I don't know if it's _correct_ thing, but I see a lot of packages do this in nixpkgs.

``` nix
postInstall = ''
  mkdir -p $out/nix-support
  echo ${lib.getLib yaml-cpp} > $out/nix-support/mod-runtime-deps
'';
```

I'd be concerned if this list expands to includes lots of stuff, though, since it's dependent on the mods.
