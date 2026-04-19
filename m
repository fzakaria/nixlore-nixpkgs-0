From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery: remove pytest-xdist due to hangs w/o sandbox
Date: Sun, 19 Apr 2026 05:30:42 +0000
Message-ID: <511212.c4275252284@nixpkgs.nixlore.dev>
In-Reply-To: <511212@nixpkgs.nixlore.dev>
References: <511212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511212#issuecomment-4275252284
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this change:
> 
> ```
> celery> = 3234 passed, 34 skipped, 350 deselected, 3 xfailed, 65 warnings in 153.45s (0:02:33) =
> ```
> 
> On master:
> 
> ```
> celery> ===== 3234 passed, 34 skipped, 3 xfailed, 116 warnings in 78.13s (0:01:18) =====
> ```

On master, with sandbox=false, the build hangs forever in `pytestRemoveBytecodePhase` unless pytest-xdist is removed. (It happens the same on Darwin and Linux; it looks like a Darwin-only error due to the Hydra sandbox settings.) 

I've enabled `pytest-xdist` for Linux only.
