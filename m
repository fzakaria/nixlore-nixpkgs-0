From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsncd: Skip some tests on big-endian
Date: Sun, 20 Jul 2025 09:46:08 +0000
Message-ID: <426747.c3094400237@nixpkgs.nixlore.dev>
In-Reply-To: <426747@nixpkgs.nixlore.dev>
References: <426747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426747#issuecomment-3094400237
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's what nsncd code does, it doesn't confirm yet whether glibc does this.

If glibc also uses native encoding in their wire protocol, we should probably explicitly write it down, and [conditionalize](https://doc.rust-lang.org/reference/conditional-compilation.html#target_endian) tests with prerecorded-on-little-endian values to their endianness.

I'm not saying we shouldn't do the conditionalization in nixpkgs in the meantime, but ultimately this should end up as a cfg_attr in nsncd.
