From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davix: 0.8.7 -> 0.8.10
Date: Wed, 15 Oct 2025 19:50:15 +0000
Message-ID: <450957.rc2433757507@nixpkgs.nixlore.dev>
In-Reply-To: <450957.patch.4ae54c36243e@nixpkgs.nixlore.dev>
References: <450957@nixpkgs.nixlore.dev> <450957.patch.4ae54c36243e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450957#discussion_r2433757507
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfal2/package.nix b/pkgs/by-name/gf/gfal2/package.nix
> @@ -109,6 +109,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        "src/plugins/srm/CMakeLists.txt"
> +        "src/plugins/xrootd/CMakeLists.txt"
> +        "src/utils/CMakeLists.txt"
> +        "src/version/CMakeLists.txt"
> +      ];
> +    in
> +    ''
> +      for f in ${toString cmakeFiles}; do

Nitpicking:

```suggestion
      for f in ${lib.escapeShellArgs cmakeFiles}; do
```
