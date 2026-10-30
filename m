From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `meta.broken` not populated from `meta.problems`?
Date: Fri, 30 Oct 2026 12:48:21 +0000
Message-ID: <580965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580965
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/blob/314fdd4533c7a0911ad4b25c1de333f58ba5e1b8/pkgs/stdenv/generic/check-meta.nix#L609-L611 I assumed that `meta.broken` should be populated from `meta.problems` if they are specified directly, but that seems to be not the case:

E.g. with the recently added `unsupportedPython`:

```
nix-repl> :p nixpkgs.python311Packages.aiohomematic.meta.problems 
{
  unsupportedPython = {
    kind = "broken";
    message = "aiohomematic-2026.10.5 not supported for interpreter python3.11";
  };
}

nix-repl> :p nixpkgs.python311Packages.aiohomematic.meta.broken   
false
```

or directly specified:

```
nix-repl> :p nixpkgs.xla.meta.problems
{
  unsupported-cuda-toolkit = {
    kind = "broken";
    message = "Unsupported cuda version for XLA.\n  Current `cudaManifestHash`: 76a7f7c417d1f6c0212a8c187c685fa4af6f99f675219227ac9a405f1007744c\n  Supported hash(es): 41d8c351dd9ceb95086c8fc2ebcb49b317c5082393220e5919372a7860487c60\n";
  };
}

nix-repl> :p nixpkgs.xla.meta.broken   
false
```

@ShamrockLee @andir Am I misinterpreting something or is this actually a bug?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580965
