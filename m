From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Tue, 26 May 2026 16:49:44 +0000
Message-ID: <493004.c4546424792@nixpkgs.nixlore.dev>
In-Reply-To: <493004@nixpkgs.nixlore.dev>
References: <493004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493004#issuecomment-4546424792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be `buildPackages.runtimeShellPackage` (`runtimeShell` is a string pointing to the executable), and I'm not familiar with `outputChecks.bin.` prefix for `disallowedReferences` but other then that this sounds good to me. Were you thinking of adding this disallowed reference to every cross compiled package?

I was also wondering whether you've checked the general solution in https://github.com/NixOS/nixpkgs/pull/481311 and it is not good if `HOST_PATH` includes host's `runtimeShellPackage`.
