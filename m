From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsncd: Skip some tests on big-endian
Date: Sun, 20 Jul 2025 08:59:48 +0000
Message-ID: <426747.c3094371061@nixpkgs.nixlore.dev>
In-Reply-To: <426747@nixpkgs.nixlore.dev>
References: <426747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426747#issuecomment-3094371061
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the wire protocol different depending on the endianness of the system, or is the serialization endianess-specific, even though it shouldn't?

Yes, most of the sizes used in the wire protocol are 32 bits native endian integers. So, depending on the CPU arch and system, it'll be big or little endian.

Edit: see https://github.com/twosigma/nsncd/blob/b66ca27ce50f8cb8ba11ea0cca18da412b0e30e0/src/handlers.rs#L1012
