From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocblas: rocblaslt error: Cannot read TensileLibrary_lazy_gfx1100.dat: No such file or directory
Date: Sat, 16 Aug 2025 18:18:23 +0000
Message-ID: <434280.c3193830449@nixpkgs.nixlore.dev>
In-Reply-To: <434280@nixpkgs.nixlore.dev>
References: <434280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434280#issuecomment-3193830449
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, rocblas should not attempt to load shaders from hipblas. The file it tries to load is missing from hipblas distribution but it's present in rocblas distribution (/nix/store/*-rocblas-6.3.3/lib/rocblas/library/).

```
➜ find /nix/store -type f -name 'TensileLibrary_lazy_gfx1100.dat' -print
/nix/store/0qm4fzx7y72nfvjnya16qhqj189v23j6-rocblas-6.3.3/lib/rocblas/library/TensileLibrary_lazy_gfx1100.dat
/nix/store/px69bwjh3iyvp7lbs24q0593w9ny5zsq-rocblas-6.3.3/lib/rocblas/library/TensileLibrary_lazy_gfx1100.dat
/nix/store/dabbsd24a5kiw73nr3290hipab3n7zll-rocblas-6.3.3/lib/rocblas/library/TensileLibrary_lazy_gfx1100.dat
```

I've tried to set `export ROCBLAS_TENSILE_LIBPATH=/nix/store/px69bwjh3iyvp7lbs24q0593w9ny5zsq-rocblas-6.3.3/lib/rocblas/library` but for some reason it doesn't help.

Another relevant variable is `HIPBLASLT_TENSILE_LIBPATH`. If I set `export HIPBLASLT_TENSILE_LIBPATH=/nix/store/px69bwjh3iyvp7lbs24q0593w9ny5zsq-rocblas-6.3.3/lib/rocblas/library`, I see a different error message (`rocblaslt error: Could not load /nix/store/px69bwjh3iyvp7lbs24q0593w9ny5zsq-rocblas-6.3.3/lib/rocblas/library/TensileLibrary_lazy_gfx1100.dat`). It finds the file but still fails to load it without explanation.
