From: "Vaniell0" <Vaniell0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16, gccgo16, gfortran16, gnat16: init at 16.1.0
Date: Sat, 09 May 2026 00:10:09 +0000
Message-ID: <515877.c4410702752@nixpkgs.nixlore.dev>
In-Reply-To: <515877@nixpkgs.nixlore.dev>
References: <515877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515877#issuecomment-4410702752
X-GitHub-Login: Vaniell0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone using `-fuse-ld=mold`: gcc16 ships a new `libatomic_asneeded.so` linker script with `INPUT(AS_NEEDED(-latomic))`. mold 2.40.4 (currently pinned in nixpkgs) doesn't parse that and fails with `library not found: AS_NEEDED`. Support landed in mold 2.41.0 (2026-04-13).
