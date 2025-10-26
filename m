From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos: 12.12.1 -> 16.1.0
Date: Sun, 26 Oct 2025 11:57:53 +0000
Message-ID: <455656.c3448455700@nixpkgs.nixlore.dev>
In-Reply-To: <455656@nixpkgs.nixlore.dev>
References: <455656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455656#issuecomment-3448455700
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think xyce should switch to cmake build system in align.

trilinos has ref to stdenv.cc and binutils, which make the final closure lagre, we should nuk-ref them.
trilinos has so many component that might be silently enabled/disabled, we should find a generic way decide which components are commonly needed. Also, it has many tpl (third party libraries) dependencies that might optionally affect it's components functionality.

Ref: 
1. debian: https://sources.debian.org/src/trilinos/16.1.0-2/debian/rules#L89-L190
2. petsc: https://gitlab.com/petsc/petsc/-/blob/main/config/BuildSystem/config/packages/Trilinos.py?ref_type=heads
3. spack: https://github.com/spack/spack-packages/blob/develop/repos/spack_repo/builtin/packages/trilinos/package.py
