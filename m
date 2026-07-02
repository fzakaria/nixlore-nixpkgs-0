From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-fontconfig: fix build issue with dejavu
Date: Thu, 02 Jul 2026 08:52:18 +0000
Message-ID: <525462.c4863932262@nixpkgs.nixlore.dev>
In-Reply-To: <525462@nixpkgs.nixlore.dev>
References: <525462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525462#issuecomment-4863932262
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't know what to make of this. 

the package seems to build sometimes but not always. Today it is building on my system but hydra logs tell a fuller story. 
https://hydra.nixos.org/job/nixpkgs/staging-next/python313Packages.python-fontconfig.x86_64-linux

when I try to reproduce the test issue on a different Linux system (Alma) the seemingly "buggy" line `fonts = fontconfig.query(family='dejavu serif', lang='en')`  in the test returns the fonts consistently in the correct order and passes the tests.

it is a hard sell to fix the test upstream if the issue is seemingly only in nixpkgs. 
https://github.com/lilydjwg/python-fontconfig/issues/16

On the flip-side I am still not familiar enough with nix to really pinpoint where the issue is with nix specifically. 

Any input is welcome. @ethancedwards8 , i would love to have your thoughts.
