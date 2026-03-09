From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Mon, 09 Mar 2026 09:33:48 +0000
Message-ID: <496822.c4022397897@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4022397897
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if you'd use `python3.override { packageOverrides = self: super: { ... }; }` for your entire system, you'd probably need to build a massive amount of python packages with the overriden Numpy.

I still think you should discuss it with the Numpy maintainers - they write in their docs that their code attempts to detect old CPUs at runtime, and it seems to not be the case here. This is not even necessarily a Nixpkgs specific issue.
