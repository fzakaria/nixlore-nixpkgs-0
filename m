From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rubyPackages_3_5.nokogiri
Date: Fri, 14 Nov 2025 18:25:37 +0000
Message-ID: <459215.c3534015913@nixpkgs.nixlore.dev>
In-Reply-To: <459215@nixpkgs.nixlore.dev>
References: <459215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459215#issuecomment-3534015913
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, going from [the package's history on Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/rubyPackages_3_5.nokogiri.x86_64-darwin), the failure is likely to come from this range of commits:


 - https://github.com/NixOS/nixpkgs/compare/82b10b2a0af6d18829a4e1e3716290087d8fe997..6fef05c0c49f9a481e554622c88953dc6356b760

```
82b10b2a0af6d18829a4e1e3716290087d8fe997..6fef05c0c49f9a481e554622c88953dc6356b760
```

I don't have a Darwin system to test with, but if you can spare the time to try two things, that may be helpful.

Can you try (separately) both:

(1) Building on top of #461637.

(2) Building on top of current "NixOS unstable" (c5ae371f1a6a7fd27823bc500d9390b38c05fa55), but first undoing what #461637 fixes? To undo the problem, you can use:

```
 $ git checkout 109b9812728b3b25888771a038149f3a229cfe3d^ -- pkgs/top-level/ruby-packages.nix pkgs/development/ruby-modules/with-packages/Gemfile
```

> This checks out these two exact files from the commit before #442347 was merged, and that problematic PR is in the range of commits where `nokogiri` started not building anymore.
