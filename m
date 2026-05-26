From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Tue, 26 May 2026 16:42:48 +0000
Message-ID: <493004.c4546344687@nixpkgs.nixlore.dev>
In-Reply-To: <493004@nixpkgs.nixlore.dev>
References: <493004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493004#issuecomment-4546344687
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be sufficient to add `buildInputs = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) bash;`, I had initially tried something somewhat overcomplicated.

I think we could add `outputChecks.bin.disallowedReferences = lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) buildPackages.runtimeShell` or similar as a check, though I will need to make sure that refers to the correct shell.
