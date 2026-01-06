From: "twice5023" <twice5023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unigine-superposition: error: hash mismatch in fixed-output derivation
Date: Tue, 06 Jan 2026 23:22:10 +0000
Message-ID: <469329.c3716707786@nixpkgs.nixlore.dev>
In-Reply-To: <469329@nixpkgs.nixlore.dev>
References: <469329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469329#issuecomment-3716707786
X-GitHub-Login: twice5023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging into `unigine-heaven` and `unigine-superposition`:

I got the file corresponding to the old hash from archive.org

The difference is that the new `.run` file itself was generated using `Makeself` version `2.4.0` instead  of `2.1.5`.

The actual program assets are the same. After extracting I compared them using `diffoscope`. The only differences are the file permissions.

```
$ wget https://web.archive.org/web/20250908125806if_/https://assets.unigine.com/d/Unigine_Heaven-4.0.run

$ nix --extra-experimental-features "nix-command flakes" hash file old/Unigine_Heaven-4.0.run 
sha256-G7AgSpvZsL2/L+I6oMMhKZBcs4cEAJi4FTMt2zlvNqc=

$ nix --extra-experimental-features "nix-command flakes" hash file new/Unigine_Heaven-4.0.run 
sha256-UtsuXe3VYh18K/qTa0gsCnzGmzBhYnjvGZUT1JTY45c=

$ chmod u+x Unigine_Heaven-4.0.run
$ ./Unigine_Heaven-4.0.run --noexec --target content
Creating directory content
Verifying archive integrity... All good.
Uncompressing Unigine Heaven Benchmark.............................................................................

$ diffoscope old/content/ new/content/
[...]
$ diffoscope old/content/ new/content/ --exclude-directory-metadata yes
```

```
$ wget https://web.archive.org/web/20250411140923if_/https://assets.unigine.com/d/Unigine_Superposition-1.1.run

$ nix --extra-experimental-features "nix-command flakes" hash file old/Unigine_Superposition-1.1.run 
sha256-zZ634FUbLggErgMn3OfnH0MF8eDcjeD6vshdkc6nH4o=

$ nix --extra-experimental-features "nix-command flakes" hash file new/Unigine_Superposition-1.1.run 
sha256-dJThxzv1nvIWFRPV1cudm/+9hHmSnUl2rFO2lV3lgPg=

[...]
```

So AFAICT it's safe to go ahead and update the hashes.
