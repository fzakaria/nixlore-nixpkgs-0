From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Sun, 26 Apr 2026 15:07:13 +0000
Message-ID: <507139.c4322322295@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4322322295
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @deftdawg try it now? Want to make sure this rebase went correctly.
> 
> > NIXPKGS_ALLOW_UNFREE=1 nix build "github:nixos/nixpkgs?ref=b6295243a52e8ede13cbed72a28ddaaf3cb58776#lmstudio" --impure
> 
> It didn't work... Gemini said it's because some stuff is not available inside Nix sandbox, I'm going to see if I can find time to debug it
> 
> ```
> nix log /nix/store/aspa62gp9x67gfvk28y53sfk7ydjya43-lmstudio-0.4.12-1.drv
> warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/aspa62gp9x67gfvk28y53sfk7ydjya43-lmstudio-0.4.12-1.drv^*'
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/pj4yrlrynrhjd5bnc1fcfw9f6i2w1bak-LM-Studio-0.4.12-1-arm64.dmg
> Creating temp directory
> Mounting DMG file into "/tmp/nix-JqskP0sV9Z"
> Checksumming Protective Master Boot Record (MBR : 0)…
> Protective Master Boot Record (MBR :: verified   CRC32 $32D8CC4F
> Checksumming GPT Header (Primary GPT Header : 1)…
>  GPT Header (Primary GPT Header : 1): verified   CRC32 $6992C50A
> Checksumming GPT Partition Data (Primary GPT Table : 2)…
> GPT Partition Data (Primary GPT Tabl: verified   CRC32 $F5D9C1B3
> Checksumming  (Apple_Free : 3)…
>                     (Apple_Free : 3): verified   CRC32 $00000000
> Checksumming disk image (Apple_APFS : 4)…
> ^H
>          disk image (Apple_APFS : 4): verified   CRC32 $1A5FCB36
> Checksumming  (Apple_Free : 5)…
>                     (Apple_Free : 5): verified   CRC32 $00000000
> Checksumming GPT Partition Data (Backup GPT Table : 6)…
> GPT Partition Data (Backup GPT Table: verified   CRC32 $F5D9C1B3
> Checksumming GPT Header (Backup GPT Header : 7)…
>   GPT Header (Backup GPT Header : 7): verified   CRC32 $7C098470
> verified   CRC32 $BFA70357
> /dev/disk6              GUID_partition_scheme
> /dev/disk6s1            Apple_APFS
> /dev/disk7              EF57347C-0000-11AA-AA11-0030654
> /dev/disk7s1            41504653-0000-11AA-AA11-0030654 /private/tmp/nix-JqskP0sV9Z
> Copying extracted content into "sourceRoot"
> source root is .
> setting SOURCE_DATE_EPOCH to timestamp 1776945746 of file "./env-vars"
> warning: file "./env-vars" may be generated; SOURCE_DATE_EPOCH may be non-deterministic
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> no configure script, doing nothing
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> no Makefile or custom buildPhase, doing nothing
> Running phase: installPhase
> @nix { "action": "setPhase", "phase": "installPhase" }
> No such file or directory
> Ejecting temp directory
> "disk6" ejected.
> ```

- b6295243a52e8ede13cbed72a28ddaaf3cb58776 did not work for me either same way

> I ran nixpkgs-review:
> 
> ```
> --------- Report for 'aarch64-darwin' ---------
> 2 packages built:
> lmstudio nixpkgs-manual
> ```
> 
> and built and ran the app too:
> 
> ```
> NIXPKGS_ALLOW_UNFREE=1 nix build "github:nixos/nixpkgs?ref=2ff9c783ebda94cbcb09defcce64a222deb725cd#lmstudio" --impure
> 
> ./result/Applications/LM\ Studio.app/Contents/MacOS/LM\ Studio
> ```
> 
> all good.

- this 2ff9c783ebda94cbcb09defcce64a222deb725cd worked for me well
