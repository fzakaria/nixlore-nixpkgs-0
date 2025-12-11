From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Thu, 11 Dec 2025 13:41:56 +0000
Message-ID: <462247.c3641993578@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#issuecomment-3641993578
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failure seems caused by #467550. Staging bumped `tls_2_1_12` to `tls_2_1_13` (guessing in #460624), so eval fails:

```
       >        error: attribute 'tls_2_1_12' missing
       >        at /nix/store/am23prhsgmcvcz3jiv1gmrxali6q1j49-source/pkgs/development/haskell-modules/configuration-common.nix:3027:41:
       >          3026|       "haskellPackages.http2-tls: tls override can be removed"
       >          3027|       (super.http2-tls.override { tls = self.tls_2_1_12; });
       >              |                                         ^
       >          3028|
       >        Did you mean tls_2_1_13?
```

Will just wait for that to get resolved, I guess…
