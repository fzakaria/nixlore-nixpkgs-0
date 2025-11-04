From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 04 Nov 2025 10:40:57 +0000
Message-ID: <434721.rc2489885614@nixpkgs.nixlore.dev>
In-Reply-To: <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2489885614
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -14,22 +14,51 @@
> [...]
> +
> +  # New method for v7+ versions that use ZIP releases
> +  onlyoffice_newfetch =
> +    version: hash:
> +    fetchurl {
> +      url = "https://github.com/cryptpad/onlyoffice-editor/releases/download/${version}/onlyoffice-editor.zip";
> +      inherit hash;
> +    };

This can be refactored into a single function. Then, to use it, you can just pass `onlyoffice_fetch oo`.

```suggestion
  onlyoffice_fetch =
    {
      rev ? null,
      version ? null,
      hash,
      ...
    }:
    assert (
      lib.assertMsg (lib.xor (rev == null) (
        version == null
      )) "onlyoffice_fetch requires one of either `rev` or `version` to be provided (not both)."
    );
    if rev != null then
      fetchFromGitHub {
        inherit rev hash;
        owner = "cryptpad";
        repo = "onlyoffice-builds";
      }
    # New method for v7+ versions that use ZIP releases
    else
      fetchurl {
        url = "https://github.com/cryptpad/onlyoffice-editor/releases/download/${version}/onlyoffice-editor.zip";
        inherit hash;
      };
```
