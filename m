From: "MoonsilverTV" <MoonsilverTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.23.1 -> 0.23.2
Date: Thu, 03 Sep 2026 19:28:14 +0000
Message-ID: <559512.c5531002527@nixpkgs.nixlore.dev>
In-Reply-To: <559512@nixpkgs.nixlore.dev>
References: <559512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559512#issuecomment-5531002527
X-GitHub-Login: MoonsilverTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to break at least one downstream package (linux x86_64):

As part of `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 559512"`
I get
```
error: Cannot build '/nix/store/3n3wkrasy3sr0xzjgxg0klf1n6n4i288-python3.13-tokenizers-0.22.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9bj6inz04k3h7bwglrr4x7s4dfzshw1g-python3.13-tokenizers-0.22.1-dist
         /nix/store/hx3qhacprrm79q1fj0wl32ar097bclx6-python3.13-tokenizers-0.22.1
       Last 25 log lines:
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-metadata-check-hook.sh
       > Using pythonMetadataCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing setuptools-rust-hook
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/959k25bn813jcq02hw9zhzvbqhypnld4-source
       > source root is source/bindings/python
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/bindings/python/tests/utils.py"
       > Running phase: patchPhase
       > substituteStream() in derivation python3.13-tokenizers-0.22.1: ERROR: pattern return\ hf_hub_download\(repo_id=HF_TEST_REPO\,\ filename=filename\,\ repo_type=\"dataset\"\) doesn't match anything in file 'tests/utils.py'
       For full logs, run:
         nix log /nix/store/3n3wkrasy3sr0xzjgxg0klf1n6n4i288-python3.13-tokenizers-0.22.1.drv
```

with 
```
❯ rg -n 'tokenizers' pkgs/ | rg 'overrideAttrs|override'
pkgs/by-name/fr/frigate/package.nix:46:      tokenizers = super.tokenizers.overridePythonAttrs (
```

I found
https://github.com/NixOS/nixpkgs/blob/f27873c5cf52d10e829cc8218da5015006d8767c/pkgs/by-name/fr/frigate/package.nix#L49

Which apparently you introduced a few days ago here: https://github.com/NixOS/nixpkgs/commit/e25118aea46b47619569bd9cd377d1123dc4bb72 to handle incompatibilities between transformers 4.* and the latest tokenizers. I don't know what the cleanest way to handle this is. Obviously you could just unset the postPatch in the override :thinking: But if this is expected to be a persistent problem, maybe it'd be better to keep this lib packaged with two versions? (one up to date and one compatible with transformers 4)

I'm trying to get a full run of nixpkgs-review but it seems I'll have to do some tweaking to not overload my system so I can't promise if or when I finish that, but i'll try over the next days / weekend.

In any case the diff itself LGTM
