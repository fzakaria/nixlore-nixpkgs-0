From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Wed, 01 Apr 2026 21:02:20 +0000
Message-ID: <500040.rc3024642758@nixpkgs.nixlore.dev>
In-Reply-To: <500040.rc3009233881@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev> <500040.rc3009233881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#discussion_r3024642758
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix

this is likely a case similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix.

The default installPhase invokes `make`, which is avoided previously because we set our own installPhase.

just make it 

```nix
installPhase = ''
  runHook preInstall
  runHook postInstall
'';
```

so that the hook (and all phases) can still run. If that doesn't work, I'd say drop this one for now and we can do it in its own PR.
