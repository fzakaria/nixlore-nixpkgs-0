From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Thu, 30 Jul 2026 14:09:48 +0000
Message-ID: <545650.c5131894616@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5131894616
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two tests that stand out to me are the ext_rep.py one (why doesn't the fix https://github.com/sagemath/sage/issues/25921 work here?) and the Maxima failure you mentioned. Can you reproduce the Maxima failure locally?

I think the other failing tests are timing-related. For example, see https://github.com/NixOS/nixpkgs/pull/538506#issuecomment-5085550287 for a comment on multi_polynomial_libsingular.pyx. I don't mind tweaking these tests to be less flaky (as I did in #537530).
