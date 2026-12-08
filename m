From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{crypton-x509-validation,tls}: Drop test disabling on powerpc64-linux, haskellPackages.crypton: Adjust comment about disabled tests
Date: Tue, 08 Dec 2026 17:46:58 +0000
Message-ID: <598526.c7525762320@nixpkgs.nixlore.dev>
In-Reply-To: <598526@nixpkgs.nixlore.dev>
References: <598526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598526#issuecomment-7525762320
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran crypton's test suite on ppc64 big-endian (Debian sid, GHC 9.10.3): ChaCha still fails in the newer releases, with 15 of 2270 tests in 1.1.5 (all ChaCha and ChaCha20-Poly1305) and 83 of 3910 in 2.3.2 (the same, plus MD5's prefix hashes). Both are byte-order bugs in crypton's C code, now reported as kazu-yamamoto/crypton#399.
