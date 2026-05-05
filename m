From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpufetch: fails to detect NVIDIA GPU (CUDA backend disabled on NixOS)
Date: Tue, 05 May 2026 22:48:33 +0000
Message-ID: <516500.c4383718917@nixpkgs.nixlore.dev>
In-Reply-To: <516500@nixpkgs.nixlore.dev>
References: <516500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516500#issuecomment-4383718917
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine if `config.cudaSupport` is on:

```command
$ NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#pkgsCuda.gpufetch --impure
MapSMtoCores for SM 8.9 is undefined.  Default to use 128 Cores/SM
[NOTE]: gpufetch is in beta. The provided information may be incomplete or wrong.
If you want to help to improve gpufetch, please compare the output of the program
with a reliable source which you know is right (e.g, techpowerup.com) and report
any inconsistencies to https://github.com/Dr-Noob/gpufetch/issues
                                   
                  MMMMMMMMMMMMMMMMMMMMMMMMMMMMMM  Name:                   NVIDIA GeForce RTX 4090
                  MMMMMMMMMMMMMMMMMMMMMMMMMMMMMM  GPU processor:          AD102
                .::   'MMMMMMMMMMMMMMMMMMMMMMMMM  Microarchitecture:      Ada Lovelace (8.9)
           ccllooo;:;.       ;MMMMMMMMMMMMMMMMMM  Technology:             4nm
       cloc       :ooollcc:     :MMMMMMMMMMMMMMM  Max Frequency:          2520 MHz
    cloc      :ccl;      lolc,     ;MMMMMMMMMMMM  SMs:                    128
.cloo:    :clo    ;c:      .ool;     MMMMMMMMMMM  Cores/SM:               128
  ooo:    ooo     :ool,  .cloo.    ;lMMMMMMMMMMM  CUDA Cores:             16384
   ooo:    ooc    :ooooccooo.    :MMMM  lMMMMMMM  Tensor Cores:           512
     ooc.   ool:  :oooooo'    ,cloo.        MMMM  Memory:                 24 GiB GDDR6X
      ool:.    olc:       .:cloo.          :MMMM  Memory frequency:       1312 MHz
         olc,     ;:::cccloo.          :MMMMMMMM  Bus width:              384 bit
            olcc::;              ,:ccloMMMMMMMMM  L2 Size:                72 MiB
                  :......oMMMMMMMMMMMMMMMMMMMMMM  Peak Performance:       82.58 TFLOP/s
                  :lllMMMMMMMMMMMMMMMMMMMMMMMMMM  Peak Performance (MMA): 660.60 TFLOP/s
```
