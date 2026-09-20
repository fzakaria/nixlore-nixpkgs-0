From: "kjanat" <kjanat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Sun, 20 Sep 2026 20:07:46 +0000
Message-ID: <561437.rc4057954260@nixpkgs.nixlore.dev>
In-Reply-To: <561437.patch.ac3c547cfd58@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev> <561437.patch.ac3c547cfd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#discussion_r4057954260
X-GitHub-Login: kjanat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
> @@ -5,34 +5,70 @@
> [...]
> +    shellcheck
> +    python3Packages.pyflakes
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    export GOFLAGS=''${GOFLAGS//-trimpath/}
> +    go test ./...

```suggestion
    go test . ./cmd/... ./internal/...
```

Adresses https://github.com/NixOS/nixpkgs/pull/561437#pullrequestreview-5260549416 build failure without networking.

The tests used to exercise documentation generation against a local test server, which is not needed to validate the binary.
