From: "Sir-Walrus" <Sir-Walrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Tue, 23 Sep 2025 10:10:49 +0000
Message-ID: <444543.c3323302834@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3323302834
X-GitHub-Login: Sir-Walrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inode non-uniqueness won't break in the Nix store _for the reason of mutability_.

As you see, mutability isn't the only way for hardlinks to break things.

> seems just some optimization

I tested it; I nerfed dlls/ntdll/loader.c find_fileid_module() and find_existing_module().

I immediately got various failures from `dlls/kernel32/tests/x86_64-windows/kernel32_test.exe loader`. Breaking only one of those two fails similarly.

Just as gofman said.
