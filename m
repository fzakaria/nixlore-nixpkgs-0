From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: zlib: switch to CMake
Date: Sat, 21 Feb 2026 02:19:52 +0000
Message-ID: <491862.c3937950275@nixpkgs.nixlore.dev>
In-Reply-To: <491862@nixpkgs.nixlore.dev>
References: <491862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491862#issuecomment-3937950275
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So digging through the the stdenv definitions, the problem isn't that zlib is in there - that's also in the stdenv definition for Linux as well. However, the difference seems to be that cmake/cmakeMinimal are in the Darwin stdenv and not in the Linux one, thus inducing the circular dependency.
