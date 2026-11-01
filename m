From: "viberaven" <viberaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama{,-cpu,-cuda,-rocm,-vulkan}: use strictDeps and structuredAttrs, migrate variants to by-name
Date: Sun, 01 Nov 2026 15:19:45 +0000
Message-ID: <580724.c6559883074@nixpkgs.nixlore.dev>
In-Reply-To: <580724@nixpkgs.nixlore.dev>
References: <580724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580724#issuecomment-6559883074
X-GitHub-Login: viberaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed head `34deaa0413b787e8f855aa98909dcca5842fd962`. I found two regressions affecting package customization:

1. **[P2] Preserve the variants’ existing `.override` arguments.** [The new CUDA wrapper](https://github.com/NixOS/nixpkgs/blob/34deaa0413b787e8f855aa98909dcca5842fd962/pkgs/by-name/ol/ollama-cuda/package.nix#L1-L7), like the other three wrappers, accepts only `ollama`. The outer `callPackage` replaces the returned derivation’s `.override` with one targeting this wrapper, so previously valid overrides now fail during evaluation. For example, from the PR checkout:

   ```sh
   nix eval --impure --raw --expr 'let pkgs = import ./. { system = "x86_64-linux"; config.allowUnfree = true; }; in (pkgs.ollama-cuda.override { cudaArches = [ "sm_86" ]; }).drvPath'
   ```

   This now reports `function 'anonymous lambda' called with unexpected argument 'cudaArches'`; the old direct `callPackage` definition succeeds. `ollama-rocm.override { rocmGpuTargets = [ "gfx1030" ]; }` fails similarly, preventing users from selecting GPU targets. Please preserve argument forwarding to the underlying Ollama function in all four wrappers, or retain the direct definitions.

2. **[P2] Update the CMake flag expansion when enabling structured attributes.** [Adding `__structuredAttrs = true`](https://github.com/NixOS/nixpkgs/blob/34deaa0413b787e8f855aa98909dcca5842fd962/pkgs/by-name/ol/ollama/package.nix#L158) turns `cmakeFlags` into a Bash array, but [the `preBuild` command still expands `$cmakeFlags`](https://github.com/NixOS/nixpkgs/blob/34deaa0413b787e8f855aa98909dcca5842fd962/pkgs/by-name/ol/ollama/package.nix#L306-L315). An `overrideAttrs` supplying multiple CMake flags therefore silently loses every entry after the first. I reproduced this using the actual evaluated `preBuild` hook in isolated Nix derivations with a stub `cmake`: `[ "-DFIRST=1" "-DSECOND=2" ]` passes both arguments without structured attributes, but only `-DFIRST=1` with them. Expanding the array as `"''${cmakeFlags[@]}"` in the Nix string restores both; `concatTo` can support both attribute representations. The default empty flag list does not expose this regression.

Validation: all five default `x86_64-linux` derivations evaluate successfully; the four moved variants match the corresponding direct-call derivations before customization. Tested argument overrides for all four variants and the CMake flag handling described above. No full Ollama build or GPU runtime test was performed.

Disclosure: this review was generated with Codex (gpt-6-astra), using source inspection, Nix evaluation, and isolated Nix/Bash probes to verify the findings.
