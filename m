From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/wrappers: enforce target executable is ELF"
Date: Thu, 22 Oct 2026 15:01:03 +0000
Message-ID: <570085.c6343936061@nixpkgs.nixlore.dev>
In-Reply-To: <570085@nixpkgs.nixlore.dev>
References: <570085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570085#issuecomment-6343936061
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to posterity. 

The rationale of this change is
> Loading bash, python or perl scripts via SUID or extensive capabilities is dangerous.
> PERL5LIB, PYTHONPATH or BASH_ENV make these things trivial LPE primitives.

ELF files are no different, though: they're interpreted by the dynamic loader and there are equivalent variables like `LD_LIBRARY_PATH`, `LD_PRELOAD`.

Apparently, though, these variables are ignored for setuid binaries. So, I guess this is a bit more secure.
