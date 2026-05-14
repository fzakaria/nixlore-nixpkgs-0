From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add patch to remove bad test on aarch64
Date: Thu, 14 May 2026 20:38:53 +0000
Message-ID: <520114.rc3244143937@nixpkgs.nixlore.dev>
In-Reply-To: <520114.rc3244133682@nixpkgs.nixlore.dev>
References: <520114@nixpkgs.nixlore.dev> <520114.rc3244133682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520114#discussion_r3244143937
X-GitHub-Login: wegank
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

(And I suspect the issue is related to OpenBLAS, as in https://github.com/NixOS/nixpkgs/pull/513589#issuecomment-4445943747)
