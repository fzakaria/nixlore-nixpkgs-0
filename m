From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 21:31:50 +0000
Message-ID: <513858.rc3213919017@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213734640@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213734640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213919017
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -784,10 +784,14 @@ let
> [...]
> +                    raw =
> +                      if attrs ? outputChecks.${name} then
> +                        zipAttrsWith (_: concatLists) [
> +                          attrsOutputChecksFiltered
> +                          (makeOutputChecks attrs.outputChecks.${name})
> +                        ]
> +                      else
> +                        attrsOutputChecksFiltered;

Actually, this is causing some rebuilds for a few odd packages. Do you see a reason that this wouldn't always give the correct behavior?
```nix
if
  !attrs ? outputs
  && !attrs ? outputChecks
  && (attrsOutputChecks == { } || attrsOutputChecksFiltered == { })
then
  {
    out = { };
  }
else
  builtins.listToAttrs (
    map (name: {
      inherit name;
      value =
        let
          raw =
            if attrs ? outputChecks.${name} then
              zipAttrsWith (_: concatLists) [
                attrsOutputChecksFiltered
                (makeOutputChecks attrs.outputChecks.${name})
              ]
            else
              attrsOutputChecksFiltered;
        in
        # separateDebugInfo = true will put all sorts of files in
        # the debug output which could carry references, but
        # that's "normal". Notably it symlinks to the source.
        # So disable reference checking for the debug output
        if separateDebugInfo' && name == "debug" then
          removeAttrs raw [
            "allowedReferences"
            "allowedRequisites"
            "disallowedReferences"
            "disallowedRequisites"
          ]
        else
          raw;
    }) outputs
  );
```
