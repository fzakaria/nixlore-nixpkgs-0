From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 01:41:48 +0000
Message-ID: <557896.rc3900005105@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3900005105
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +              ]
> +              ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +                (lib.cmakeFeature "CMAKE_LINKER_TYPE" "LLD") # Darwin fails to link correctly using ld64 (see above).
> +              ];
> +
> +            # Make sure LLDB can find the Swift compiler shared libraries.
> +            postInstall =
> +              (old.postInstall or "")

```
>  nix build --file . swiftPackages.llvmPackages.lldb-manpages
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'lldb-manpages-17.0.0'
         whose name attribute is located at /Users/ihrachyshka/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'postInstall' of derivation 'lldb-manpages-17.0.0'
         at /Users/ihrachyshka/src/nixpkgs/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix:110:13:
          109|             # Make sure LLDB can find the Swift compiler shared libraries.
          110|             postInstall =
             |             ^
          111|               (old.postInstall or "")

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce null to a string: null
```
