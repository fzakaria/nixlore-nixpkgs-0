From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobufc: unpin standard version to fix build with gcc 16
Date: Sat, 25 Jul 2026 19:49:49 +0000
Message-ID: <538023.c5080322948@nixpkgs.nixlore.dev>
In-Reply-To: <538023@nixpkgs.nixlore.dev>
References: <538023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538023#issuecomment-5080322948
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we use autoreconfHook to regen those files?

Unfortunately not. `protobufc` already uses `autoreconfHook`. The issue here is in the Autoconf macros themselves, not the generated configure script. The problematic macros are https://github.com/protobuf-c/protobuf-c/blob/master/m4/ax_cxx_compile_stdcxx.m4 and https://github.com/protobuf-c/protobuf-c/blob/4719fdd7760624388c2c5b9d6759eb6a47490626/configure.ac#L72.
