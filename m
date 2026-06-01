From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy-unwrapped: 2.83.2 -> 2.84.0
Date: Mon, 01 Jun 2026 17:38:09 +0000
Message-ID: <526742.c4595017401@nixpkgs.nixlore.dev>
In-Reply-To: <526742@nixpkgs.nixlore.dev>
References: <526742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526742#issuecomment-4595017401
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand the failure correctly, then the CMAKE build tries to compile both `{aarch64,x86_64}-darwin` in the same derivation, and then fails in the linking stage as the dependencies are only provided for the current platform by nix.

@drupol Are you familiar with the supported CMAKE flags, is it possible to restrict the build system to only build for the active build platform in nix?
