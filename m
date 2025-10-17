From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-latest-bin-unwrapped: 143.0.1 -> 144.0
Date: Fri, 17 Oct 2025 16:37:17 +0000
Message-ID: <452561.c3416311235@nixpkgs.nixlore.dev>
In-Reply-To: <452561@nixpkgs.nixlore.dev>
References: <452561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452561#issuecomment-3416311235
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 it's broken on Darwin:
```sh
error:
       … while querying the derivation named 'thunderbird-bin-144.0'

       … in the condition of the assert statement
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/customisation.nix:412:15:
          411|             outPath =
          412|               assert condition;
             |               ^
          413|               drv.${outputName}.outPath;

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:841:18:
          840|       };
          841|       validity = checkMeta.assertValidity { inherit meta attrs; };
             |                  ^
          842|

       … while calling 'assertValidity'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:779:5:
          778|   assertValidity =
          779|     { meta, attrs }:
             |     ^
          780|     let

       … while evaluating a branch condition
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:784:5:
          783|     in
          784|     if validity ? handled then
             |     ^
          785|       validity

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:781:18:
          780|     let
          781|       validity = checkValidity attrs;
             |                  ^
          782|       inherit (validity) valid;

       … while calling anonymous lambda
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:499:5:
          498|     in
          499|     attrs:
             |     ^
          500|     # Check meta attribute types first, to make sure it is always called even when there are other issues

       … while evaluating a branch condition
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:505:5:
          504|     in
          505|     if res != [ ] then
             |     ^
          506|       {

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:503:13:
          502|     let
          503|       res = checkMeta (attrs.meta or { });
             |             ^
          504|     in

       … while calling 'checkMeta'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:472:5:
          471|   checkMeta =
          472|     meta:
             |     ^
          473|     optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:473:5:
          472|     meta:
          473|     optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
             |     ^
          474|

       … while calling 'optionals'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:811:21:
          810|   */
          811|   optionals = cond: elems: if cond then elems else [ ];
             |                     ^
          812|

       … while calling the 'concatMap' builtin
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:473:33:
          472|     meta:
          473|     optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
             |                                 ^
          474|

       … while calling anonymous lambda
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:473:44:
          472|     meta:
          473|     optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
             |                                            ^
          474|

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:473:50:
          472|     meta:
          473|     optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
             |                                                  ^
          474|

       … while calling anonymous lambda
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:455:8:
          454|     in
          455|     k: v:
             |        ^
          456|     if metaTypes ? ${k} then

       … while evaluating a branch condition
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:457:7:
          456|     if metaTypes ? ${k} then
          457|       if metaTypes'.${k} v then
             |       ^
          458|         [ ]

       … while calling the 'isAttrs' builtin
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:457:10:
          456|     if metaTypes ? ${k} then
          457|       if metaTypes'.${k} v then
             |          ^
          458|         [ ]

       … while evaluating the attribute 'identifiers'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:675:7:
          674|
          675|       identifiers =
             |       ^
          676|         let

       … in the left operand of the update (//) operator
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:761:9:
          760|         v1
          761|         // {
             |         ^
          762|           inherit v1 purlParts;

       … while evaluating a branch condition
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/check-meta.nix:757:15:
          756|             ${if cpe != null then "cpe" else null} = cpe;
          757|             ${if purl != null then "purl" else null} = purl;
             |               ^
          758|           };

       … while evaluating the attribute 'src.meta.identifiers.purl'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix:68:3:
           67|
           68|   src = fetchurl {
             |   ^
           69|     inherit (source) url sha256;

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix:68:9:
           67|
           68|   src = fetchurl {
             |         ^
           69|     inherit (source) url sha256;

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/trivial.nix:1009:5:
         1008|     # TODO: Should we add call-time "type" checking like built in?
         1009|     __functor = self: f;
             |     ^
         1010|     __functionArgs = args;

       … while calling anonymous lambda
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/build-support/fetchurl/default.nix:56:1:
           55|
           56| {
             | ^
           57|   # URL to fetch.

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/build-support/fetchurl/default.nix:226:1:
          225|
          226| stdenvNoCC.mkDerivation (
             | ^
          227|   (

       … while calling 'mkDerivation'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:66:18:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                  ^
           67|

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:66:29:
           65|   */
           66|   mkDerivation = fnOrAttrs: makeDerivationExtensible (toFunction fnOrAttrs);
             |                             ^
           67|

       … while calling 'makeDerivationExtensible'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:77:5:
           76|   makeDerivationExtensible =
           77|     rattrs:
             |     ^
           78|     let

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:138:22:
          137|
          138|       finalPackage = mkDerivationSimple overrideAttrs args;
             |                      ^
          139|

       … while calling 'mkDerivationSimple'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:778:5:
          777|     # * [package attributes]: https://nixos.org/manual/nix/stable/glossary#package-attribute-set
          778|     {
             |     ^
          779|

       … in the condition of the assert statement
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:806:5:
          805|     # Policy on acceptable hash types in nixpkgs
          806|     assert
             |     ^
          807|       attrs ? outputHash

       … in the right operand of the IMPL (->) operator
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:808:7:
          807|       attrs ? outputHash
          808|       -> (
             |       ^
          809|         let

       … while evaluating a branch condition
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:812:9:
          811|         in
          812|         if algo == "md5" then throw "Rejected insecure ${algo} hash '${attrs.outputHash}'" else true
             |         ^
          813|       );

       … while evaluating the attribute 'outputHashAlgo'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/build-support/fetchurl/default.nix:253:21:
          252|     # New-style output content requirements.
          253|     inherit (hash_) outputHashAlgo outputHash;
             |                     ^
          254|

       … while evaluating a branch condition
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/build-support/fetchurl/default.nix:151:5:
          150|   hash_ =
          151|     if
             |     ^
          152|       with lib.lists;

       … while calling the 'lessThan' builtin
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/build-support/fetchurl/default.nix:161:9:
          160|         ]
          161|       ) > 1
             |         ^
          162|     then

       … while calling the 'length' builtin
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/build-support/fetchurl/default.nix:153:7:
          152|       with lib.lists;
          153|       length (
             |       ^
          154|         filter (s: s != "") [

       … while calling the 'filter' builtin
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/build-support/fetchurl/default.nix:154:9:
          153|       length (
          154|         filter (s: s != "") [
             |         ^
          155|           hash

       … while calling anonymous lambda
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/build-support/fetchurl/default.nix:154:17:
          153|       length (
          154|         filter (s: s != "") [
             |                 ^
          155|           hash

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix:60:12:
           59|
           60|   source = lib.findFirst (sourceMatches mozLocale) defaultSource sources;
             |            ^
           61|

       … while calling 'findFirst'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:638:20:
          637|   findFirst =
          638|     pred: default: list:
             |                    ^
          639|     let

       … while evaluating a branch condition
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:642:5:
          641|     in
          642|     if index == null then default else elemAt list index;
             |     ^
          643|

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:640:15:
          639|     let
          640|       index = findFirstIndex pred null list;
             |               ^
          641|     in

       … while calling 'findFirstIndex'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:568:20:
          567|   findFirstIndex =
          568|     pred: default: list:
             |                    ^
          569|     let

       … while evaluating a branch condition
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:598:5:
          597|     in
          598|     if resultIndex < 0 then default else resultIndex;
             |     ^
          599|

       … while calling the 'lessThan' builtin
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:598:20:
          597|     in
          598|     if resultIndex < 0 then default else resultIndex;
             |                    ^
          599|

       … while calling the 'foldl'' builtin
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:583:21:
          582|       # We start with index -1 and the 0'th element of the list, which satisfies the invariant
          583|       resultIndex = foldl' (
             |                     ^
          584|         index: el:

       … while calling anonymous lambda
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:584:16:
          583|       resultIndex = foldl' (
          584|         index: el:
             |                ^
          585|         if index < 0 then

       … while evaluating a branch condition
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:587:11:
          586|           # No match yet before the current index, we need to check the element
          587|           if pred el then
             |           ^
          588|             # We have a match! Turn it into the actual index to prevent future iterations from modifying it

       … from call site
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/lib/lists.nix:587:14:
          586|           # No match yet before the current index, we need to check the element
          587|           if pred el then
             |              ^
          588|             # We have a match! Turn it into the actual index to prevent future iterations from modifying it

       … while calling 'sourceMatches'
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix:44:27:
           43|
           44|   sourceMatches = locale: source: (isPrefixOf source.locale locale) && source.arch == arch;
             |                           ^
           45|

       … in the right operand of the AND (&&) operator
         at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix:44:69:
           43|
           44|   sourceMatches = locale: source: (isPrefixOf source.locale locale) && source.arch == arch;
             |                                                                     ^
           45|

       error: attribute 'aarch64-darwin' missing
       at /Users/seclark/.cache/nixpkgs-review/rev-c9c0f049fe91c9a870f3baca909d9001be2f20d6/nixpkgs/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix:40:10:
           39|
           40|   arch = mozillaPlatforms.${stdenv.hostPlatform.system};
             |          ^
           41|
```
