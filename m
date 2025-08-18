From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Mon, 18 Aug 2025 22:11:07 +0000
Message-ID: <434721.rc2283610841@nixpkgs.nixlore.dev>
In-Reply-To: <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2283610841
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -148,7 +149,10 @@ buildNpmPackage {
>        --run "if ! [ -d customize ]; then \"${lib.getExe nodejs}\" \"$out_cryptpad/scripts/build.js\"; fi"
>    '';
>  
> -  passthru.tests.cryptpad = nixosTests.cryptpad;
> +  passthru = {

(can't comment out of context on github, for this bit:)
>     # and fix absolute symlink to /build...
>    ln -Tfs ../../src/tweetnacl "$out_cryptpad/www/components/tweetnacl"

I think this fails now upstream fixed their mess:
```
cryptpad> ln: /nix/store/qap1w05d8fd75zxxxlv170l0y9v1djsj-cryptpad-2025.6.0/lib/node_modules/cryptpad/www/components/tweetnacl: cannot overwrite directory
```

I removed the `ln` locally and it goes a bit further, but fails because of missing curl or something?
```
...
cryptpad> 'oldest_needed_version' is not set. Setting it to v8.
cryptpad> curl needs to be installed to run this script
error: builder for '/nix/store/cfdcpdy9d90kbzipp17iavjwfz4a2il3-cryptpad-2025.6.0.drv' failed with exit code 1
```

And I don't have time to look further right now, but with ofborg down ATM I'd appreciate if at least the package would build when you open a PR...
