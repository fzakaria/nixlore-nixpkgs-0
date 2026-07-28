From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphify: 0.4.23 -> 0.9.28
Date: Tue, 28 Jul 2026 10:18:27 +0000
Message-ID: <546600.c5102867743@nixpkgs.nixlore.dev>
In-Reply-To: <546600@nixpkgs.nixlore.dev>
References: <546600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546600#issuecomment-5102867743
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed an update: also set `dontCheckPythonMetadata` on `graphify`.

The attribute and command are `graphify`, but upstream publishes the distribution as `graphifyy`, and `pythonMetadataCheckPhase` resolves the distribution by `pname`. The plain `nix-build -A graphify` does not run that phase, so this is latent there, but any consumer hits it:

```
nix-build -E 'with import ./. {}; python3.withPackages (_: [ (python3.pkgs.toPythonModule graphify) ])'
=> importlib.metadata.PackageNotFoundError: No package metadata was found for graphify
```

Verified both `nix-build -A graphify` and the `toPythonModule` expression above now succeed on x86_64-linux.
