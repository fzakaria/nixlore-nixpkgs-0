From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Tue, 12 Aug 2025 10:18:11 +0000
Message-ID: <432529.rc2269386719@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2267102929@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2267102929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2269386719
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -47,6 +47,10 @@
>    ./config/xdg/sounds.nix
>    ./config/xdg/terminal-exec.nix
>    ./config/zram.nix
> +  ./contracts/default.nix

that explanation seems to add up, given after commenting those lines the error seems to change:

details
```
~/code/nixpkgs> nix-build nixos/release.nix -A manual.x86_64-linux
these 3 derivations will be built:
  /nix/store/vinkj8blr6mrsy2k5z8lk0n6i11l3vjj-lazy-options.json.drv
  /nix/store/qzykfx31izdzq9c2inyvpm48xxm07x1n-options.json.drv
  /nix/store/29xq1kdbafpar7v70zwag14l73cigwa8-nixos-manual-html.drv
these 12 paths will be fetched (14.00 MiB download, 49.57 MiB unpacked):
  /nix/store/a8s3qf5ydqbpqcshg1dgga9lag3xgbbp-brotli-1.1.0
  /nix/store/lnab2vg7mcwddh63rimw1vh82nplzsxj-brotli-1.1.0-dev
  /nix/store/7bcdsr7fykhji6dy8gq8jzd8qjswf13v-documentation-highlighter
  /nix/store/my02p81al90i4anmaz79ad98a397zrri-nixos-render-docs-0.0
  /nix/store/8d4pij8ir718s90cj8yrhhrxd5pc81bw-nixos-test-driver-docstrings
  /nix/store/fgx655d67ry55jw7dddmb49avywqkvyb-options.json
  /nix/store/lk0mhvqjffjx087p8wlwf71agdkz71ha-options.json
  /nix/store/xiw440bqysi2p7dr375nca54in97b0vi-options.json
  /nix/store/58dmrdsib24m3468d9n5s7g9g2gcgqmg-python3.13-markdown-it-py-3.0.0
  /nix/store/kiyxdnmd5j4b5i124imq8jcgh4zgcrwq-python3.13-mdit-py-plugins-0.4.2
  /nix/store/aa0shvk4589im4w2wsq5qxiws381q9k8-python3.13-mdurl-0.1.2
  /nix/store/7i6x1w92r7njk1fvmq2fwhz7fjsd26pa-source
copying path '/nix/store/7bcdsr7fykhji6dy8gq8jzd8qjswf13v-documentation-highlighter' from 'https://cache.nixos.org'...
copying path '/nix/store/8d4pij8ir718s90cj8yrhhrxd5pc81bw-nixos-test-driver-docstrings' from 'https://cache.nixos.org'...
copying path '/nix/store/fgx655d67ry55jw7dddmb49avywqkvyb-options.json' from 'https://cache.nixos.org'...
copying path '/nix/store/lk0mhvqjffjx087p8wlwf71agdkz71ha-options.json' from 'https://cache.nixos.org'...
copying path '/nix/store/xiw440bqysi2p7dr375nca54in97b0vi-options.json' from 'https://cache.nixos.org'...
copying path '/nix/store/7i6x1w92r7njk1fvmq2fwhz7fjsd26pa-source' from 'https://cache.nixos.org'...
copying path '/nix/store/aa0shvk4589im4w2wsq5qxiws381q9k8-python3.13-mdurl-0.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/a8s3qf5ydqbpqcshg1dgga9lag3xgbbp-brotli-1.1.0' from 'https://cache.nixos.org'...
building '/nix/store/vinkj8blr6mrsy2k5z8lk0n6i11l3vjj-lazy-options.json.drv'...
copying path '/nix/store/58dmrdsib24m3468d9n5s7g9g2gcgqmg-python3.13-markdown-it-py-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lnab2vg7mcwddh63rimw1vh82nplzsxj-brotli-1.1.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kiyxdnmd5j4b5i124imq8jcgh4zgcrwq-python3.13-mdit-py-plugins-0.4.2' from 'https://cache.nixos.org'...
error:
       … from call site
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/lib/eval-cacheable-options.nix:1:1:
            1| {
             | ^
            2|   libPath,

       … while calling anonymous lambda
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/lib/eval-cacheable-options.nix:1:1:
            1| {
             | ^
            2|   libPath,

       … while evaluating the attribute 'optionsNix'
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/doc/manual/default.nix:158:36:
          157| rec {
          158|   inherit (optionsDoc) optionsJSON optionsNix optionsDocBook;
             |                                    ^
          159|

       … while evaluating the attribute 'optionsNix'
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/lib/make-options-doc/default.nix:180:11:
          179| rec {
          180|   inherit optionsNix;
             |           ^
          181|

       … while calling the 'listToAttrs' builtin
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/lib/make-options-doc/default.nix:167:16:
          166|
          167|   optionsNix = builtins.listToAttrs (
             |                ^
          168|     map (o: {

       … while calling the 'map' builtin
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/lib/make-options-doc/default.nix:168:5:
          167|   optionsNix = builtins.listToAttrs (
          168|     map (o: {
             |     ^
          169|       name = o.name;

       … from call site
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/lib/make-options-doc/default.nix:120:17:
          119|   filteredOpts = lib.filter (opt: opt.visible && !opt.internal) transformedOpts;
          120|   optionsList = lib.flip map filteredOpts (
             |                 ^
          121|     opt:

       … while calling 'flip'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/trivial.nix:306:11:
          305|   flip =
          306|     f: a: b:
             |           ^
          307|     f b a;

       … while calling the 'map' builtin
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/trivial.nix:307:5:
          306|     f: a: b:
          307|     f b a;
             |     ^
          308|

       … while calling the 'filter' builtin
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/lib/make-options-doc/default.nix:119:18:
          118|   transformedOpts = map transformOptions rawOpts;
          119|   filteredOpts = lib.filter (opt: opt.visible && !opt.internal) transformedOpts;
             |                  ^
          120|   optionsList = lib.flip map filteredOpts (

       … while calling the 'map' builtin
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/lib/make-options-doc/default.nix:118:21:
          117|   rawOpts = lib.optionAttrSetToDocList options;
          118|   transformedOpts = map transformOptions rawOpts;
             |                     ^
          119|   filteredOpts = lib.filter (opt: opt.visible && !opt.internal) transformedOpts;

       … from call site
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/lib/make-options-doc/default.nix:117:13:
          116| let
          117|   rawOpts = lib.optionAttrSetToDocList options;
             |             ^
          118|   transformedOpts = map transformOptions rawOpts;

       … while calling 'optionAttrSetToDocList''
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/options.nix:570:8:
          569|   optionAttrSetToDocList' =
          570|     _: options:
             |        ^
          571|     concatMap (

       … while calling the 'concatMap' builtin
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/options.nix:571:5:
          570|     _: options:
          571|     concatMap (
             |     ^
          572|       opt:

       … from call site
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/options.nix:609:8:
          608|       [ docOption ] ++ optionals subOptionsVisible subOptions
          609|     ) (collect isOption options);
             |        ^
          610|

       … while calling 'collect'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/attrsets.nix:866:11:
          865|   collect =
          866|     pred: attrs:
             |           ^
          867|     if pred attrs then

       … while calling the 'concatMap' builtin
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/attrsets.nix:870:7:
          869|     else if isAttrs attrs then
          870|       concatMap (collect pred) (attrValues attrs)
             |       ^
          871|     else

       … while calling 'collect'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/attrsets.nix:866:11:
          865|   collect =
          866|     pred: attrs:
             |           ^
          867|     if pred attrs then

       … while calling the 'concatMap' builtin
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/attrsets.nix:870:7:
          869|     else if isAttrs attrs then
          870|       concatMap (collect pred) (attrValues attrs)
             |       ^
          871|     else

       … while calling 'collect'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/attrsets.nix:866:11:
          865|   collect =
          866|     pred: attrs:
             |           ^
          867|     if pred attrs then

       … while calling the 'concatMap' builtin
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/attrsets.nix:870:7:
          869|     else if isAttrs attrs then
          870|       concatMap (collect pred) (attrValues attrs)
             |       ^
          871|     else

       … while calling 'collect'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/attrsets.nix:866:11:
          865|   collect =
          866|     pred: attrs:
             |           ^
          867|     if pred attrs then

       … while evaluating a branch condition
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/attrsets.nix:867:5:
          866|     pred: attrs:
          867|     if pred attrs then
             |     ^
          868|       [ attrs ]

       … from call site
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/attrsets.nix:867:8:
          866|     pred: attrs:
          867|     if pred attrs then
             |        ^
          868|       [ attrs ]

       … while calling 'isType'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/types.nix:103:20:
          102|   outer_types = rec {
          103|     isType = type: x: (x._type or "") == type;
             |                    ^
          104|

       … from call site
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/types.nix:103:24:
          102|   outer_types = rec {
          103|     isType = type: x: (x._type or "") == type;
             |                        ^
          104|

       … while calling anonymous lambda
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:854:37:
          853|
          854|       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
             |                                     ^
          855|

       … while evaluating the attribute 'matchedOptions'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:820:13:
          819|           {
          820|             matchedOptions = evalOptionValue loc opt defns';
             |             ^
          821|             unmatchedDefns = [ ];

       … from call site
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:820:30:
          819|           {
          820|             matchedOptions = evalOptionValue loc opt defns';
             |                              ^
          821|             unmatchedDefns = [ ];

       … while calling 'evalOptionValue'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:1052:15:
         1051|   evalOptionValue =
         1052|     loc: opt: defs:
             |               ^
         1053|     let

       … in the left operand of the update (//) operator
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:1090:5:
         1089|     warnDeprecation opt
         1090|     // {
             |     ^
         1091|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;

       … from call site
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:1085:9:
         1084|       warnDeprecation =
         1085|         warnIf (opt.type.deprecationMessage != null)
             |         ^
         1086|           "The type `types.${opt.type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${opt.type.deprecationMessage}";

       … while calling 'warnIf'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/trivial.nix:825:18:
          824|   */
          825|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                  ^
          826|

       … while evaluating a branch condition
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/trivial.nix:825:23:
          824|   */
          825|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                       ^
          826|

       … from call site
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:817:19:
          816|           let
          817|             opt = fixupOptionType loc (mergeOptionDecls loc decls);
             |                   ^
          818|           in

       … while calling 'fixupOptionType'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:1296:10:
         1295|   fixupOptionType =
         1296|     loc: opt:
             |          ^
         1297|     if opt.type.getSubModules or null == null then

       … while evaluating a branch condition
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:1297:5:
         1296|     loc: opt:
         1297|     if opt.type.getSubModules or null == null then
             |     ^
         1298|       opt // { type = opt.type or types.unspecified; }

       … from call site
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:817:40:
          816|           let
          817|             opt = fixupOptionType loc (mergeOptionDecls loc decls);
             |                                        ^
          818|           in

       … while calling 'mergeOptionDecls'
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:940:10:
          939|   mergeOptionDecls =
          940|     loc: opts:
             |          ^
          941|     foldl'

       … while calling the 'foldl'' builtin
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:941:5:
          940|     loc: opts:
          941|     foldl'
             |     ^
          942|       (

       … while calling anonymous lambda
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:943:14:
          942|       (
          943|         res: opt:
             |              ^
          944|         let

       … in the right operand of the update (//) operator
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:1001:11:
         1000|           opt.options
         1001|           // res
             |           ^
         1002|           // {

       … in the right operand of the update (//) operator
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:1002:11:
         1001|           // res
         1002|           // {
             |           ^
         1003|             declarations = res.declarations ++ [ opt._file ];

       … in the right operand of the update (//) operator
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:1023:11:
         1022|           }
         1023|           // typeSet
             |           ^
         1024|       )

       … while evaluating a branch condition
         at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:978:20:
          977|                     "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
          978|               else if opt.options.type ? functor.wrappedDeprecationMessage then
             |                    ^
          979|                 { type = addDeprecatedWrapped opt.options.type; }

       … while evaluating the attribute 'options.type'
         at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/modules/services/web-apps/nextcloud.nix:1024:7:
         1023|     fileBackup = lib.mkOption {
         1024|       type = config.contracts.fileBackup.consumer;
             |       ^
         1025|     };

       error: attribute 'contracts' missing
       at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/modules/services/web-apps/nextcloud.nix:1024:14:
         1023|     fileBackup = lib.mkOption {
         1024|       type = config.contracts.fileBackup.consumer;
             |              ^
         1025|     };
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.

error: builder for '/nix/store/vinkj8blr6mrsy2k5z8lk0n6i11l3vjj-lazy-options.json.drv' failed with exit code 1;
       last 25 log lines:
       >        … while evaluating a branch condition
       >          at /nix/store/xq9gm26vql7v1d7alaq4q20fvr5rgaw7-lib/modules.nix:978:20:
       >           977|                     "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
       >           978|               else if opt.options.type ? functor.wrappedDeprecationMessage then
       >              |                    ^
       >           979|                 { type = addDeprecatedWrapped opt.options.type; }
       >
       >        … while evaluating the attribute 'options.type'
       >          at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/modules/services/web-apps/nextcloud.nix:1024:7:
       >          1023|     fileBackup = lib.mkOption {
       >          1024|       type = config.contracts.fileBackup.consumer;
       >              |       ^
       >          1025|     };
       >
       >        error: attribute 'contracts' missing
       >        at /nix/store/349j6vlcdmf2a2xv0vz4mq7yb6wix7ql-nixos/modules/services/web-apps/nextcloud.nix:1024:14:
       >          1023|     fileBackup = lib.mkOption {
       >          1024|       type = config.contracts.fileBackup.consumer;
       >              |              ^
       >          1025|     };
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
       >
       > Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
       >
       For full logs, run 'nix log /nix/store/vinkj8blr6mrsy2k5z8lk0n6i11l3vjj-lazy-options.json.drv'.
error: 1 dependencies of derivation '/nix/store/qzykfx31izdzq9c2inyvpm48xxm07x1n-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/29xq1kdbafpar7v70zwag14l73cigwa8-nixos-manual-html.drv' failed to build
```
