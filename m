From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dedupe-pylbfgs: fix tests
Date: Thu, 14 May 2026 21:44:22 +0000
Message-ID: <519894.rc3244458921@nixpkgs.nixlore.dev>
In-Reply-To: <519894.patch.bf36349072d8@nixpkgs.nixlore.dev>
References: <519894@nixpkgs.nixlore.dev> <519894.patch.bf36349072d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519894#discussion_r3244458921
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dedupe-pylbfgs/tests-numpy-2.4.patch b/pkgs/development/python-modules/dedupe-pylbfgs/tests-numpy-2.4.patch
> @@ -0,0 +1,25 @@
> [...]
> +         def f(x, g, *args):
> +-            g[0] = 2 * x
> +-            return x ** 2
> ++            g[0] = 2 * x[0]
> ++            return x[0] ** 2
> + 
> +         with pytest.warns(UserWarning, match="OWL-QN"):
> +             xmin = fmin_lbfgs(f, 100., orthantwise_c=1, line_search='default')

```suggestion
```
