From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 23 Jun 2026 15:39:38 +0000
Message-ID: <531798.rc3460998481@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3460998481
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,85 @@
> [...]
> +      "resources/app/extensions";
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ]
> +  # The Darwin release is a zip.
> +  # stdenv unpacks the Linux tarball (tar.gz) natively.
> +  ++ lib.optional stdenvNoCC.hostPlatform.isDarwin unzip;

Using `optionals` is sometimes preferred to `optional` when dealing with a list likely to be added-to/removed-from over time (such as an "all darwin dependencies" list)

```suggestion
  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
    unzip
  ];
```

(not blocking, just a tip)
