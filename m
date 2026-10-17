From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Sat, 17 Oct 2026 20:11:07 +0000
Message-ID: <573955.rc4304307269@nixpkgs.nixlore.dev>
In-Reply-To: <573955.rc4297247645@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev> <573955.rc4297247645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#discussion_r4304307269
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix

> Okay so looking at that patch, we could add it as an override, but it occurs to me that `alien.libraries.finder` should not be how we find libraries anyway, it's meant more as a tool in the spirit of [ctypes.util.find_library](https://docs.python.org/3/library/ctypes.html#ctypes.util.find_library).

The observation is that library loading does not work without supplying an ld.so.cache. So, it seems that the cache is used somewhere to find them.

> Would it be a better approach to not use this to find libraries and just have dll names set in the various vocabs like we typically do? e.g. , `libsqlite3.so.0`?

On NixOS, that would mean to supply full paths. I would rather not inject full paths in every vocab as that makes them less reusable.

> Alternatively, we could have alien.libraries.finder.nixos that is specialized and auto-selected for this use case.

That seems to be the best solution!

> Also, I noticed `adjust-paths-in-unit-tests-0.102.patch`, and so that won't be needed in Factor 0.103:
> 
> [factor/factor@a647359](https://github.com/factor/factor/commit/a647359a93fedd1fa6478ec6fcc49922c57d8b96)

That's nice!
