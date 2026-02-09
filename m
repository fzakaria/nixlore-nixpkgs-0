From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: use lib.extendMkDerivation
Date: Mon, 09 Feb 2026 20:32:03 +0000
Message-ID: <487780.rc2784389610@nixpkgs.nixlore.dev>
In-Reply-To: <487780.patch.c6e75196c77b@nixpkgs.nixlore.dev>
References: <487780@nixpkgs.nixlore.dev> <487780.patch.c6e75196c77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487780#discussion_r2784389610
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -907,67 +907,83 @@ rec {
> [...]
> +          ***
> +
> +          _EOF_
> +          exit 1
> +        '';
> +      };
> +
> +    inheritFunctionArgs = false;

This does two things:
#488794
1. Allow `extendMkDerivation` to manage the merging by default
2. Fixes `meta.position` when the name is not provided with the url
3. Deprecates url-only
```suggestion
      {
        outputHashMode = hashMode;
        outputHashAlgo = hashAlgo_;
        outputHash = hash_;
        preferLocalBuild = true;
        builder = writeScript "restrict-message" ''
          source ${stdenvNoCC}/setup
          cat <<_EOF_

          ***
          ${msg}
          ***

          _EOF_
          exit 1
        '';
      }
      // (lib.optionalAttrs (name == null) {
        # The case of providing `url`, but not `name`. This has
        # weird interactions with the positoining system

        # When we set `name` explicitly here, we override where the
        # position is read from. So we must fix it here.
        pos = lib.unsafeGetAttrPos "url" args;

        # If a name is not provided, use the basename of the url
        name = builtins.warn "providing a URL without a name is deprecated" baseNameOf (toString url);
      });

    inheritFunctionArgs = false;
```
