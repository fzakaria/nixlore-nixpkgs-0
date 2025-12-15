From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Mon, 15 Dec 2025 06:46:34 +0000
Message-ID: <469378.c3653755460@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3653755460
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for me worked in general, though haven't done much testing yet. That said, looks like amdsmi fails atm because it's trying to apply an old patch that's been integrated already:

```
       Output paths:
         /nix/store/s9v4j3xrivrvk62mi5gjc2brd1dpl02m-amdsmi-7.0.1
       Last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/p5xfhr0zmh6xy3203nlh7mavww64i5j9-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/1j2bp2i0q9wigk34f1fl76z3wqla8fqd-esmi-to-tag-4.2.patch
       > patching file CMakeLists.txt
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file CMakeLists.txt.rej
       > patching file src/amd_smi/amd_smi.cc
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/amd_smi/amd_smi.cc.rej
       For full logs, run:
         nix log /nix/store/jkdrscw76an36gm7gg1hlnly7fwb99jd-amdsmi-7.0.1.drv
```

The updated amdsmi package is still adding [this patch](https://github.com/ROCm/amdsmi/commit/49aa2af045a4bc688e6f3ee0545f12afc45c1efe.patch), but I've confirmed the source for [7.0.x](https://github.com/ROCm/amdsmi/blob/release/rocm-rel-7.0.2.1/src/amd_smi/amd_smi.cc#L6021) has the patch applied, so should be able to remove it I think.
