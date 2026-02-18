From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy: replace typer-slim with typer
Date: Wed, 18 Feb 2026 18:55:53 +0000
Message-ID: <491832.c3922580657@nixpkgs.nixlore.dev>
In-Reply-To: <491832@nixpkgs.nixlore.dev>
References: <491832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491832#issuecomment-3922580657
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like docling-core will need its typer dependency relaxed:
```
error: Cannot build '/nix/store/jkgrjsmzgy1lny1b4nb2rsbxk5m10vji-python3.13-docling-core-2.64.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/i7f5yq4wg4xgr948nfshhypgfxm4r455-python3.13-docling-core-2.64.0
         /nix/store/mgq0h5m6qjpx8fk3jq70r3qn602wy4yh-python3.13-docling-core-2.64.0-dist
       Last 25 log lines:
       > adding 'docling_core/utils/alias.py'
       > adding 'docling_core/utils/file.py'
       > adding 'docling_core/utils/generate_docs.py'
       > adding 'docling_core/utils/generate_jsonschema.py'
       > adding 'docling_core/utils/legacy.py'
       > adding 'docling_core/utils/validate.py'
       > adding 'docling_core/utils/validators.py'
       > adding 'docling_core-2.64.0.dist-info/licenses/LICENSE'
       > adding 'docling_core-2.64.0.dist-info/METADATA'
       > adding 'docling_core-2.64.0.dist-info/WHEEL'
       > adding 'docling_core-2.64.0.dist-info/entry_points.txt'
       > adding 'docling_core-2.64.0.dist-info/top_level.txt'
       > adding 'docling_core-2.64.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built docling_core-2.64.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/docling_core-2.64.0...OK
       > Repacking wheel as ./docling_core-2.64.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for docling_core-2.64.0-py3-none-any.whl
       >   - typer<0.22.0,>=0.12.5 not satisfied by version 0.24.0
       For full logs, run:
         nix log /nix/store/jkgrjsmzgy1lny1b4nb2rsbxk5m10vji-python3.13-docling-core-2.64.0.drv
```
