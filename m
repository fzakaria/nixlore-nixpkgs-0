From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2026-01-21
Date: Mon, 02 Feb 2026 08:33:59 +0000
Message-ID: <482364.c3833721244@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364#issuecomment-3833721244
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if CI should have requested a review of the maintainers that are listed for these packages. Using a LLM I wrote a script to get the maintainers of the packages listed here.

`./get-maintainers.sh`
```bash
#!/usr/bin/env bash

# Example usage:
# ./get-maintainers.sh package1 package2 package3
# or from stdin:
# cat packages.txt | ./get-maintainers.sh
# echo -e "hello\ngit\nvim" | ./get-maintainers.sh

# Read packages from arguments or stdin
if [ $# -gt 0 ]; then
  # Packages provided as arguments
  packages=("$@")
else
  # Read packages from stdin
  mapfile -t packages
fi

# Build Nix array string
nix_array=""
for pkg in "${packages[@]}"; do
  # Skip empty lines
  [[ -z "$pkg" ]] && continue
  nix_array+="\"$pkg\" "
done

nix eval --impure --expr '
let
  pkgs = import <nixpkgs> {};

  getGithubHandle = maintainer:
    if maintainer ? github then
      "@${maintainer.github}"
    else
      maintainer.name or "unknown";

  # Helper to get nested attributes like "python3Packages.numpy"
  # Returns { found = true/false; threw = true/false; value = pkg or null }
  getNestedAttr = attrPath:
    let
      parts = builtins.filter builtins.isString (builtins.split "\\." attrPath);
      helper = attrs: path:
        if path == [] then { found = true; threw = false; value = attrs; }
        else if !builtins.isAttrs attrs then { found = false; threw = false; value = null; }
        else
          let
            attrName = builtins.head path;
            # Check if attribute exists first
            hasAttr = builtins.tryEval (attrs ? ${attrName});
          in
            if !hasAttr.success then
              { found = false; threw = true; value = null; }
            else if !hasAttr.value then
              { found = false; threw = false; value = null; }
            else
              let
                attrResult = builtins.tryEval (builtins.getAttr attrName attrs);
              in
                if !attrResult.success then
                  { found = false; threw = true; value = null; }
                else
                  helper attrResult.value (builtins.tail path);
    in
      helper pkgs parts;

  getMaintainers = attr:
    let
      pkgResult = getNestedAttr attr;
      pkg = pkgResult.value;
      # Try to access meta and maintainers
      metaResult = builtins.tryEval (
        if pkg != null && pkg ? meta && pkg.meta ? maintainers
        then pkg.meta.maintainers
        else []
      );
    in
      if pkgResult.threw || !metaResult.success then
        builtins.trace "WARNING: Package attribute \"${attr}\" throws an error (likely an alias or removed package)" null
      else if !pkgResult.found then
        builtins.trace "WARNING: Package attribute \"${attr}\" does not exist in nixpkgs" null
      else
        let
          maintainers = metaResult.value;
          handles = map getGithubHandle maintainers;
        in
          "- `${attr}` maintainers: [ ${builtins.concatStringsSep " " handles} ]";

  attrs = [ '"$nix_array"' ];
  results = map getMaintainers attrs;
  validResults = builtins.filter (x: x != null) results;
in
  builtins.concatStringsSep "\n" validResults
' --raw
```
With Nixpkgs checked out on branch `staging` and this PR merged, and with
```sh
export NIX_PATH=nixpkgs=$PWD
```
I ran:
```sh
gh api repos/:owner/:repo/pulls/482364/commits --paginate --jq '.[] | .commit.message | split("\n")[0] | split(":")[0]' | grep -v '^Revert ' | ./get-maintainers.sh
```
And got:

- `python3Packages.sqlobject` maintainers: [  ]
- `python3Packages.sqlparse` maintainers: [  ]
- `python3Packages.srctools` maintainers: [ @different-name ]
- `python3Packages.srsly` maintainers: [  ]
- `python3Packages.sse-starlette` maintainers: [ @fabaff ]
- `python3Packages.sseclient-py` maintainers: [ @JamieMagee ]
- `python3Packages.ssh2-python` maintainers: [ @Infinidoge ]
- `python3Packages.stamina` maintainers: [  ]
- `python3Packages.statmake` maintainers: [  ]
- `python3Packages.statsmodels` maintainers: [  ]
- `python3Packages.stop-words` maintainers: [ @lavafroth ]
- `python3Packages.storage3` maintainers: [ @Siegema ]
- `python3Packages.strawberry-django` maintainers: [ @minijackson ]
- `python3Packages.cross-web` maintainers: [  ]
- `python3Packages.strawberry-graphql` maintainers: [ @Izorkin ]
- `python3Packages.stripe` maintainers: [  ]
- `python3Packages.supabase` maintainers: [ @Siegema ]
- `python3Packages.swagger-spec-validator` maintainers: [ @vanschelven ]
- `python3Packages.sybil` maintainers: [  ]
- `python3Packages.syne-tune` maintainers: [ @daspk04 ]
- `python3Packages.tablib` maintainers: [  ]
- `python3Packages.tadasets` maintainers: [  ]
- `python3Packages.taskw-ng` maintainers: [ @RaitoBezarius ]
- `python3Packages.tatsu-lts` maintainers: [ @alapshin ]
- `python3Packages.tatsu` maintainers: [  ]
- `python3Packages.tblib` maintainers: [ @teh ]
- `python3Packages.telethon` maintainers: [ @nyanloutre ]
- `python3Packages.templateflow` maintainers: [ @bcdarwin ]
- `python3Packages.tensorboardx` maintainers: [ @lebastr @akamaus ]
- `python3Packages.termcolor` maintainers: [  ]
- `python3Packages.termgraph` maintainers: [ @samuela ]
- `python3Packages.terminaltexteffects` maintainers: [  ]
- `python3Packages.tesla-fleet-api` maintainers: [ @fabaff ]
- `python3Packages.tesserocr` maintainers: [ @schonfinkel ]
- `python3Packages.testfixtures` maintainers: [ @siriobalmelli ]
- `python3Packages.textstat` maintainers: [ @Aleksanaa ]
- `python3Packages.textualeffects` maintainers: [ @gaelj ]
- `python3Packages.tianshou` maintainers: [ @DerDennisOP ]
- `python3Packages.tifffile` maintainers: [ @lebastr ]
- `python3Packages.time-machine` maintainers: [ @fabaff ]
- `python3Packages.tinyio` maintainers: [ @GaetanLepage ]
- `python3Packages.todoist-api-python` maintainers: [ @fabaff ]
- `python3Packages.tokenize-rt` maintainers: [ @lovesegfault ]
- `python3Packages.torchaudio` maintainers: [ @GaetanLepage @junjihashimoto ]
- `python3Packages.torchcodec` maintainers: [ @GaetanLepage ]
- `python3Packages.torchio` maintainers: [ @bcdarwin ]
- `python3Packages.torchvision` maintainers: [ @GaetanLepage ]
- `python3Packages.tornado` maintainers: [  ]
- `python3Packages.tox` maintainers: [  ]
- `python3Packages.tracerite` maintainers: [ @p0lyw0lf ]
- `python3Packages.trino-python-client` maintainers: [ @cpcloud @flokli ]
- `python3Packages.trl` maintainers: [ @hoh ]
- `python3Packages.troposphere` maintainers: [ @jlesquembre ]
- `python3Packages.trytond` maintainers: [ @udono @johbo ]
- `python3Packages.tskit` maintainers: [  ]
- `python3Packages.tt-flash` maintainers: [ @RossComputerGuy ]
- `python3Packages.tt-tools-common` maintainers: [ @RossComputerGuy ]
- `python3Packages.ttkbootstrap` maintainers: [ @e1mo ]
- `python3Packages.twine` maintainers: [  ]
- `python3Packages.type-infer` maintainers: [  ]
- `python3Packages.typecode` maintainers: [  ]
- `python3Packages.types-greenlet` maintainers: [  ]
- `python3Packages.types-mock` maintainers: [  ]
- `python3Packages.types-psutil` maintainers: [  ]
- `python3Packages.types-python-dateutil` maintainers: [ @fabaff ]
- `python3Packages.types-pyyaml` maintainers: [ @dnr ]
- `python3Packages.types-requests` maintainers: [ @fabaff ]
- `python3Packages.types-setuptools` maintainers: [ @fabaff ]
- `python3Packages.typesense` maintainers: [ @eljamm @ethancedwards8 @fricklerhandwerk @OPNA2608 @phanirithvij @Prince213 @wegank ]
- `python3Packages.tyro` maintainers: [ @hoh ]
- `python3Packages.uharfbuzz` maintainers: [  ]
- `python3Packages.uhi` maintainers: [ @veprbl ]
- `python3Packages.ujson` maintainers: [  ]
- `python3Packages.umap-learn` maintainers: [  ]
- `python3Packages.uncompyle6` maintainers: [ @melvyn2 ]
- `python3Packages.unearth` maintainers: [ @betaboon ]
- `python3Packages.unidata-blocks` maintainers: [ @TakWolf @h7x4 ]
- `python3Packages.unittest-xml-reporting` maintainers: [ @rprospero ]
- `python3Packages.universal-pathlib` maintainers: [  ]
- `python3Packages.unsloth-zoo` maintainers: [ @hoh ]
- `python3Packages.unsloth` maintainers: [ @hoh ]
- `python3Packages.unstructured-inference` maintainers: [ @happysalada ]
- `python3Packages.unstructured` maintainers: [ @happysalada ]
- `python3Packages.uplc` maintainers: [ @aciceri ]
- `python3Packages.uritools` maintainers: [ @rvolosatovs ]
- `python3Packages.urwid` maintainers: [  ]
- `python3Packages.uv-dynamic-versioning` maintainers: [ @GaetanLepage ]
- `python3Packages.uvloop` maintainers: [  ]
- `python3Packages.vcrpy` maintainers: [  ]
- `python3Packages.velbus-aio` maintainers: [ @fabaff ]
- `python3Packages.victron-mqtt` maintainers: [ @dotlambda ]
- `python3Packages.victron-vrm` maintainers: [ @dotlambda ]
- `python3Packages.viser` maintainers: [ @nim65s ]
- `python3Packages.voluptuous-openapi` maintainers: [ @mweinelt ]
- `python3Packages.voluptuous` maintainers: [ @fabaff ]
- `python3Packages.warp-lang` maintainers: [ @yzx9 ]
- `python3Packages.wazeroutecalculator` maintainers: [ @peterhoeg ]
- `python3Packages.webargs` maintainers: [ @cript0nauta ]
- `python3Packages.webassets` maintainers: [  ]
- `python3Packages.webcolors` maintainers: [  ]
- `python3Packages.websocket-client` maintainers: [ @fabaff ]
- `python3Packages.webtest` maintainers: [ @fabaff ]
- `python3Packages.wfuzz` maintainers: [ @Pamplemousse ]
- `python3Packages.wheel-filename` maintainers: [ @hafiz ]
- `python3Packages.wheel-inspect` maintainers: [ @hafiz ]
- `python3Packages.widgetsnbextension` maintainers: [  ]
- `python3Packages.wrf-python` maintainers: [ @mhaselsteiner ]
- `python3Packages.wsproto` maintainers: [  ]
- `python3Packages.wtf-peewee` maintainers: [  ]
- `python3Packages.xattr` maintainers: [  ]
- `python3Packages.xcffib` maintainers: [ @kamilchm ]
- `python3Packages.xgrammar` maintainers: [  ]
- `python3Packages.xkcdpass` maintainers: [ @peterhoeg ]
- `python3Packages.xlsxwriter` maintainers: [ @jluttine ]
- `python3Packages.xmlsec` maintainers: [ @zhaofengli ]
- `python3Packages.xstatic-bootstrap` maintainers: [ @makefu ]
- `python3Packages.xtensor-python` maintainers: [  ]
- `python3Packages.xvfbwrapper` maintainers: [ @ashgillman ]
- `python3Packages.xxhash` maintainers: [ @teh ]
- `python3Packages.xyzservices` maintainers: [ @imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen ]
- `python3Packages.yangson` maintainers: [  ]
- `python3Packages.yaspin` maintainers: [ @samuela ]
- `python3Packages.ydata-profiling` maintainers: [ @bcdarwin ]
- `python3Packages.yfinance` maintainers: [  ]
- `python3Packages.youtube-search` maintainers: [ @j0hax ]
- `python3Packages.zc-buildout` maintainers: [ @gotcha ]
- `python3Packages.zc-lockfile` maintainers: [  ]
- `python3Packages.zconfig` maintainers: [  ]
- `python3Packages.zeep` maintainers: [  ]
- `python3Packages.zeroc-ice` maintainers: [  ]
- `python3Packages.zimports` maintainers: [ @timokau ]
- `python3Packages.zodbpickle` maintainers: [  ]
- `python3Packages.zope-event` maintainers: [  ]
- `python3Packages.zope-hookable` maintainers: [  ]
- `python3Packages.zope-i18nmessageid` maintainers: [  ]
- `python3Packages.zope-interface` maintainers: [  ]
- `python3Packages.zope-proxy` maintainers: [  ]
- `python3Packages.zope-security` maintainers: [  ]
- `python3Packages.zope-testing` maintainers: [  ]
- `python3Packages.zstd` maintainers: [ @eadwu ]
- `python3Packages.traitlets` maintainers: [  ]
- `python3Packages.cffi` maintainers: [ @mweinelt @natsukium ]
- `python3Packages.sqlalchemy` maintainers: [  ]
- `python3Packages.scipy` maintainers: [ @doronbehar ]
- `python3Packages.pandas` maintainers: [ @7c6f434c ]
- `python3Packages.pytest-regressions` maintainers: [  ]
- `python3Packages.testscenarios` maintainers: [  ]
- `python3Packages.requests-mock` maintainers: [  ]
- `python3Packages.deepdiff` maintainers: [ @Mic92 @doronbehar ]
- `globus-cli` maintainers: [ @richardjacton ]
- `python3Packages.pyee` maintainers: [ @kmein ]
- `python3Packages.readme-renderer` maintainers: [ @fabaff ]
- `python3Packages.ml-dtypes` maintainers: [ @GaetanLepage @samuela ]
- `python3Packages.levenshtein` maintainers: [ @fabaff ]
- `python3Packages.google-genai` maintainers: [ @dotlambda ]
- `python3Packages.bumble` maintainers: [ @dotlambda ]
- `python3Packages.pillow-heif` maintainers: [ @D4ndellion @kuflierl ]
- `awscli` maintainers: [ @anthonyroussel ]
- `python3Packages.filterpy` maintainers: [  ]
- `python3Packages.wrapt` maintainers: [  ]
- `python3Packages.sagemaker` maintainers: [  ]
- `python3Packages.cherrypy` maintainers: [  ]
- `python3Packages.overrides` maintainers: [ @fabaff ]
- `python3Packages.home-assistant-chip-core` maintainers: [ @dotlambda @fabaff @mweinelt ]
- `python3Packages.home-assistant-chip-core` maintainers: [ @dotlambda @fabaff @mweinelt ]
- `python3Packages.securetar` maintainers: [ @fabaff ]
- `python3Packages.fs` maintainers: [ @lovek323 ]
- `python3Packages.readchar` maintainers: [ @mmahut ]
- `python3Packages.uv-build` maintainers: [ @bengsparks ]
- `python3Packages.boltons` maintainers: [ @Twey ]
- `python3Packages.langchain-tests` maintainers: [ @natsukium @sarahec ]
- `python3Packages.krb5` maintainers: [ @de11n @despsyched ]
- `python3Packages.dateparser` maintainers: [ @dotlambda ]
- `python3Packages.specfile` maintainers: [ @fabaff ]
- `python3Packages.dill` maintainers: [  ]
- `python3Packages.dulwich` maintainers: [ @k0ral @sarahec ]
- `python3Packages.numba` maintainers: [  ]
- `python3Packages.numba` maintainers: [  ]
- `python3.pkgs.numba` maintainers: [  ]
- `python3.pkgs.numba` maintainers: [  ]
- `python3.pkgs.numba` maintainers: [  ]
- `xandikos` maintainers: [ @0x4A6F ]
- `poetry` maintainers: [ @jbaum98 @dotlambda ]
- `playwright` maintainers: [ @kalekseev ]
- `python313Packages.google-cloud-iam` maintainers: [ @austinbutler @sarahec ]
- `python313Packages.google-cloud-kms` maintainers: [ @sarahec ]
- `python313Packages.pygame` maintainers: [ @emilytrau ]
- `python313Packages.pysdl2` maintainers: [ @pmiddend ]
- `python3Packages.azure-core` maintainers: [  ]
- `python3Packages.extension-helpers` maintainers: [ @fabaff ]
- `python3Packages.eth-abi` maintainers: [ @hellwolf ]
- `python3Packages.flet` maintainers: [ @heyimnova @lucasew ]
- `python3Packages.asyncpg` maintainers: [ @eadwu ]
- `python3Packages.tensorflow` maintainers: [  ]
- `python3Packages.seaborn` maintainers: [  ]
- `python3Packages.wcwidth` maintainers: [  ]
- `python3Packages.ftfy` maintainers: [ @aborsu ]
- `python3Packages.bleach` maintainers: [ @prikhi ]
- `python3Packages.huggingface-hub` maintainers: [ @GaetanLepage @osbm ]
- `python3Packages.transformers` maintainers: [ @pashashocky @happysalada ]
- `python3Packages.lerobot` maintainers: [ @GaetanLepage ]
- `python3Packages.torchtune` maintainers: [ @GaetanLepage @sarahec ]
- `pdm` maintainers: [ @cpcloud @natsukium @misilelab ]
- `python3Packages.samplerate` maintainers: [ @mweinelt ]
- `python3Packages.gradio-client` maintainers: [ @pbsds ]
- `python3Packages.asdf-astropy` maintainers: [ @fabaff ]
- `python3Packages.aocd-example-parser` maintainers: [ @fabaff ]
- `python3Packages.asyncclick` maintainers: [ @fabaff ]
- `python3Packages.archinfo` maintainers: [ @fabaff ]
- `python3Packages.py-evm` maintainers: [ @hellwolf ]
- `python3Packages.skia-pathops` maintainers: [  ]
- `python3Packages.xarray` maintainers: [ @doronbehar ]
- `python3Packages.testresources` maintainers: [ @NickCao ]
- `python3Packages.huggingface-hub` maintainers: [ @GaetanLepage @osbm ]
- `python3Packages.cython_3_1` maintainers: [  ]
- `python3Packages.pandas` maintainers: [ @7c6f434c ]
- `python3Packages.bleach` maintainers: [ @prikhi ]
- `python3Packages.pytest-sugar` maintainers: [  ]
- `rdkafka` maintainers: [ @commandodev ]
- `python3Packages.python-creole` maintainers: [ @mweinelt ]
- `python3Packages.pyppeteer` maintainers: [ @kmein ]
- `python3Packages.cadwyn` maintainers: [ @taranarmo ]
- `python3Packages.celery` maintainers: [ @fabaff ]
- `python3Packages.rq` maintainers: [ @MrMebelMan ]
- `music-assistant` maintainers: [ @mweinelt @emilylange ]
- `pretix` maintainers: [ @mweinelt ]
- `python3Packages.scspell` maintainers: [ @Guelakais ]
- `python3Packages.pytest-aiohttp` maintainers: [ @dotlambda ]
- `python3Packages.fastapi-github-oidc` maintainers: [ @Sigmanificient ]
- `python3Packages.langchain-classic` maintainers: [ @sarahec ]
- `python3Packages.shap` maintainers: [ @evax @natsukium ]
- `python3Packages.dask-image` maintainers: [ @GaetanLepage ]
- `python3Packages.apache-beam` maintainers: [ @ndl ]
- `python3Packages.bibtexparser` maintainers: [  ]
- `python3Packages.biopython` maintainers: [ @luispedro ]
- `python3Packages.tbm-utils` maintainers: [  ]
- `python3Packages.fava` maintainers: [ @Prince213 @Sigmanificient ]
- `python3Packages.fiona` maintainers: [ @imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen ]
- `python3Packages.pyspcwebgw` maintainers: [ @fabaff ]
- `python3Packages.pysignalr` maintainers: [ @dotlambda ]
- `python3Packages.nice-go` maintainers: [ @dotlambda ]
- `python3Packages.gspread` maintainers: [  ]
- `python3Packages.bluecurrent-api` maintainers: [ @dotlambda ]
- `python3Packages.bx-py-utils` maintainers: [ @dotlambda ]
- `python3Packages.sudachipy` maintainers: [ @natsukium ]

Also, note there were 2 `fixup` commits still merged in this PR:
```sh
gh api repos/:owner/:repo/pulls/482364/commits --paginate --jq '.[] | .commit.message | split("\n")[0]' | grep 'fixup!'
```
```
fixup! python3Packages.types-aiobotocore: 3.1.0 -> 3.1.1
fixup! python3Packages.array-api-compat: 1.12 -> 1.13
```
