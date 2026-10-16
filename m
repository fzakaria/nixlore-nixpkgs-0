From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 21:16:20 +0000
Message-ID: <573955.rc4299418585@nixpkgs.nixlore.dev>
In-Reply-To: <573955.rc4297247645@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev> <573955.rc4297247645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#discussion_r4299418585
X-GitHub-Login: mrjbq7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix

Okay so looking at that patch, we could add it as an override, but it occurs to me that ``alien.libraries.finder`` should not be how we find libraries anyway, it's meant more as a tool in the spirit of [ctypes.util.find_library](https://docs.python.org/3/library/ctypes.html#ctypes.util.find_library).

Would it be a better approach to not use this to find libraries and just have dll names set in the various vocabs like we typically do? e.g. , ``libsqlite3.so.0``?

Also, I noticed ``adjust-paths-in-unit-tests-0.102.patch``, and so that won't be needed in Factor 0.103:

https://github.com/factor/factor/commit/a647359a93fedd1fa6478ec6fcc49922c57d8b96
