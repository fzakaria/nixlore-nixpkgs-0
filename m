From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add patch to remove bad test on aarch64
Date: Thu, 14 May 2026 23:18:18 +0000
Message-ID: <520114.rc3244848094@nixpkgs.nixlore.dev>
In-Reply-To: <520114.rc3244133682@nixpkgs.nixlore.dev>
References: <520114@nixpkgs.nixlore.dev> <520114.rc3244133682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520114#discussion_r3244848094
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/aarch64Test.patch b/pkgs/by-name/ma/macaulay2/aarch64Test.patch
> @@ -0,0 +1,19 @@
> [...]
> +--- a/Macaulay2/packages/DeterminantalRepresentations.m2
> ++++ b/Macaulay2/packages/DeterminantalRepresentations.m2
> +@@ -1515,15 +1515,6 @@ O = first orthogonalFromOrthostochastic(A, Tolerance => 1e-10)
> + assert(isOrthogonal(O, Tolerance=>1e-5) and isDoublyStochastic A and clean(1e-8, hadamard(O, O) - A) == 0)
> + ///
> + 
> +-TEST /// -- cholesky, randomPSD
> +-eps = 1e-15

Let me get back to you- all my machines are x86, so I'm going to ask some of the Macaulay2 devs if any of them ever got anywhere with different values and if not, I will just will just amend the commit and rerun `nipkgs-gha`.
