From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mkDerivation: delay stdenv.cc checks
Date: Thu, 28 Aug 2025 10:41:45 +0000
Message-ID: <437867.c3232961968@nixpkgs.nixlore.dev>
In-Reply-To: <437867@nixpkgs.nixlore.dev>
References: <437867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437867#issuecomment-3232961968
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though that could be fixed by the old ugly `(if ... then "HAVE_LLVM" else null) = `).

I actually tried that and it still infinite recursed, presumably because the evaluator still doesn't know which attribute is being set at the point at which it has to evaluate the condition.
