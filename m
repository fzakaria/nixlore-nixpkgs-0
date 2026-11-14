From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.7.0 -> 1.8.0
Date: Sat, 14 Nov 2026 23:09:46 +0000
Message-ID: <570639.c6885676823@nixpkgs.nixlore.dev>
In-Reply-To: <570639@nixpkgs.nixlore.dev>
References: <570639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570639#issuecomment-6885676823
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> uuf... libbpf and not even pahole?

I don't think I understand what you're asking, sorry. Commit ef8bfc4526a79e8e246399646e493107a738f51d borks e.g. `pkgsCross.ppc64-elfv1.linux*` as shown above, reverting it makes the build run to completion (and then error out due to a dependency cycle between outputs introduced in #571142).

> if you have time it'd be great to try to build your own pahole with various versions of libbpf for the build

I can try to `git bisect` `libbpf` between 1.7.0 and 1.8.0 to find the point at which it starts to error out the kernel build, if that's what you're asking?

> I'd also check libbpf master already isn't fixed just in case.

Tried https://github.com/libbpf/libbpf/commit/872299d94e27d2fa9f119667c7e52268698dc760, made no difference.
