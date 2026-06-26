From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Fri, 26 Jun 2026 18:16:01 +0000
Message-ID: <450469.rc3483312535@nixpkgs.nixlore.dev>
In-Reply-To: <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r3483312535
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix

Nit picking:

Use `nativeBuildInputs` instead of the hard-coded executable path.

```suggestion
    tests.within =
      runCommand "${finalAttrs.pname}-test"
        {
          nativeBuildInputs = [
            finalAttrs.finalPackage
          ];
        }
        ''
          mkdir $out
          result=$(within $PWD $out - pwd)
          expected=$(printf '%s\n' "$PWD: $PWD" "$out: $out")
          test "$result" = "$expected"
        '';
```

It seems uncommon for the name of a `passthru.tests` test case to reference the `finalAttrs.pname` of the main package, but I have nothing against it.
