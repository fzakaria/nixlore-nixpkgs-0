From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Wed, 16 Sep 2026 17:10:10 +0000
Message-ID: <557475.c5701470615@nixpkgs.nixlore.dev>
In-Reply-To: <557475@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#issuecomment-5701470615
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens none of the stuff I've done is really specific to riscv64.  These packages have never supported cross compilation.

The problem at the moment is that the build tools expect a single compiler `CLR_CC` that can target both build (no args) and host (--target=riscv64...).  cc-wrapper doesn't allow that at the moment.

I'm sure I can get it working, but I'm torn between:

- hacking dotnet to support a CLR_CC_FOR_BUILD
- making a wrapper that handles --target
- something else
