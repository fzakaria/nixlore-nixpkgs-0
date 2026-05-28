From: "JPZ13" <JPZ13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipekit: init at 6.65.5
Date: Thu, 28 May 2026 08:59:33 +0000
Message-ID: <522171.c4562357600@nixpkgs.nixlore.dev>
In-Reply-To: <522171@nixpkgs.nixlore.dev>
References: <522171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522171#issuecomment-4562357600
X-GitHub-Login: JPZ13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @tomasriveral. I dropped darwin support because because the CLI transitively imports modernc.org/libc, whose honnef.co/go/netdb package runs open("/etc/protocols") in an init() that nix-build's darwin sandbox blocks. This means the pipekit version panics before printing the version string and versionCheckHook can't match.

We currently server darwin users through a homebrew tap, and I'll  fix the upstream modernc.org/libc dependency separately

Are there any additional steps I should take on this? I appreciate your help and reviews
