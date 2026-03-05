From: "sebschmi" <sebschmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Thu, 05 Mar 2026 14:49:18 +0000
Message-ID: <496822.c4005604600@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4005604600
X-GitHub-Login: sebschmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try the following, please
> 
> ```
> nix-shell -I nixpkgs=channel:nixpkgs-unstable -p python3.pkgs.numpy
> ```
> 
> Then execute a simple python script that uses numpy, e.g.
> 
> import numpy as np
> a = np.array([1.0, 2.0])
> b = np.array([3.0, 4.0])
> c = a + b
> print(c)
> 
> Maybe that is sufficient as a reproducer.

Yes:

```
python3 test.py
fish: Job 1, 'python3 test.py' terminated by signal SIGILL (Illegal instruction)
```
