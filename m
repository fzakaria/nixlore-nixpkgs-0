From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Wed, 28 Jan 2026 23:26:53 +0000
Message-ID: <483150.c3814458050@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3814458050
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Python 3.14 is not supposed to work for these versions.
> 
> Then, mark it as `disabled`/`broken` if `pythonAtLeast "3.14"` with a comment for context. It's far from ideal to keep build failures around.

I added:
```
     mainProgram = "fzn-cp-sat";
     maintainers = with lib.maintainers; [ andersk ];
     platforms = with lib.platforms; linux ++ darwin;
+
+    # Only version 9.15 adds support for Python 3.14: https://github.com/google/or-tools/releases/tag/v9.15
+    # Also this package is tied to pybind 2.13.6, and only 3.0.0 supports Python 3.14: https://github.com/pybind/pybind11/releases/tag/v3.0.0
+    # Also, nix review fails to build python314Packages.ortools
+    broken = python3.pythonAtLeast "3.14";
   };
 })
```
