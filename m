From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.15.2 -> 4.15.3
Date: Sun, 24 Aug 2025 09:41:40 +0000
Message-ID: <434248.c3217976884@nixpkgs.nixlore.dev>
In-Reply-To: <434248@nixpkgs.nixlore.dev>
References: <434248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434248#issuecomment-3217976884
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boogie and glasgow were already failing:

boogie with:
```
these 2 derivations will be built:
  /nix/store/hj7j9inp239a5s1wf23cj4s6kdngz1kg-source.drv
  /nix/store/gfhc68x3da0iz72xd4njrh1vwbbs4rhc-Boogie-3.5.5.drv
building '/nix/store/hj7j9inp239a5s1wf23cj4s6kdngz1kg-source.drv'...

trying https://github.com/boogie-org/boogie/archive/refs/tags/v3.5.5.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 2083k    0 2083k    0     0  2619k      0 --:--:-- --:--:-- --:--:-- 8296k
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/hj7j9inp239a5s1wf23cj4s6kdngz1kg-source.drv':
         specified: sha256-OuNzxzcoWrDCmUfQNXEif5wIY+L5jql14231m7nNBe4=
            got:    sha256-tmcio1GCyfMhjnbBE/pUqYso5HCu4SLHOYx/t0/PZTQ=
```
glasgow with:
```
Traceback (most recent call last):
  File "/build/source/himbaechel/uarch/gowin/gowin_arch_gen.py", line 1633, in <module>
    main()
    ~~~~^^
  File "/build/source/himbaechel/uarch/gowin/gowin_arch_gen.py", line 1631, in main
    ch.write_bba(args.output)
    ~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/build/source/himbaechel/uarch/gowin/../../himbaechel_dbgen/chip.py", line 944, in write_bba
    self.serialise(bba)
    ~~~~~~~~~~~~~~^^^^^
  File "/build/source/himbaechel/uarch/gowin/../../himbaechel_dbgen/chip.py", line 880, in serialise
    sg.serialise_lists(f"sg{i}", bba)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/build/source/himbaechel/uarch/gowin/../../himbaechel_dbgen/chip.py", line 679, in serialise_lists
    p.serialise(f"{context}_pipc{i}", bba)
    ^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'serialise'
```
