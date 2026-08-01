From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sat, 01 Aug 2026 20:45:14 +0000
Message-ID: <545650.c5153347056@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5153347056
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doctest/test.py` is a classic failure, first reported by our very own timokau: https://github.com/sagemath/sage/issues/26912. It doesn't happen too often in CI, so I wouldn't worry about it. The ECL one is more mysterious. It looks like there's a race where one test emits a C file (`matrixexp.c`, for example) while another test is probably deleting the temporary directory.
