From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sat, 27 Sep 2025 23:54:38 +0000
Message-ID: <446211.rc2384392795@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2384323287@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2384323287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2384392795
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    turingplus
> +  ];
> +
> +  postPatch = ''
> +    # Replace hardcoded /bin/rm in various files
> +    find . -type f -exec sed -i 's#/bin/rm#rm#g' {} +

The main reason I used `sed` instead is that there are quite a few files across the source code (in both Turing+ and OpenTxl) that have such paths.

If I use `substituteInPlace`, would it be best to just manually collect each of the relevant filenames? e.g. for this case:

```sh
substituteInPlace \
    Makefile-C \
    Makefile \
    src/xform-predef.i \
    docs/TXL-ug-11.3.html \
    test/Makefile \
    test/regression/TestAll.sh \
    src/scripts/t/txlp \
    test/regression/Makefile \
    src/scripts/t/txlc \
    src/scripts/c/unix/txlp \
    src/scripts/c/unix/txlc \
    src/scripts/c/unix/txl2c \
    src/installers/c/unix/UninstallTxl.sh \
    src/bootstrap/Makefile \
    --replace-fail '/bin/rm' 'rm' 
```

(list of files here from `rg -lF '/bin/rm'` in the OpenTxl source code)
