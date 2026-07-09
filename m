From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] freqtrade: add params for requiring `optional-dependencies` of `pyproject.toml`
Date: Thu, 09 Jul 2026 18:39:09 +0000
Message-ID: <540082.patch.0b483fdd1819@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/0b483fdd1819337810bc340107b5e1b784b0c717
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freqtrade/package.nix | 130 ++++++++++++++++----------
 1 file changed, 82 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/fr/freqtrade/package.nix b/pkgs/by-name/fr/freqtrade/package.nix
index 3bde5935aafa..6f9d7da3a326 100644
--- a/pkgs/by-name/fr/freqtrade/package.nix
+++ b/pkgs/by-name/fr/freqtrade/package.nix
@@ -3,6 +3,10 @@
   fetchFromGitHub,
   python3Packages,
   withFreqUI ? true,
+  withPlot ? false,
+  withFreqAI ? false,
+  withFreqAIRL ? false,
+  withHyperopt ? false,
 }:
 
 let
@@ -41,54 +45,84 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
     wheel
   ];
-  dependencies = with python3Packages; [
-    ccxt
-    sqlalchemy
-    (python-telegram-bot.override { inherit (dedupedDeps) httpx; })
-    humanize
-    cachetools
-    ccxt.pinnedDeps.requests
-    dedupedDeps.httpx
-    ccxt.pinnedDeps.urllib3
-    ccxt.pinnedDeps.certifi
-    jsonschema
-    scipy
-    numpy
-    pandas
-    bottleneck
-    numexpr
-    ta-lib
-    ft-pandas-ta
-    technical
-    tabulate
-    (pycoingecko.override { inherit (ccxt.pinnedDeps) requests; })
-    python-rapidjson
-    orjson
-    jinja2
-    questionary
-    prompt-toolkit
-    joblib
-    cloudpickle
-    rich
-    pyarrow
-    dedupedDeps.fastapi
-    pydantic
-    pyjwt
-    websockets
-    uvicorn
-    psutil
-    schedule
-    janus
-    ast-comments
-    aiofiles
-    ccxt.pinnedDeps.aiohttp
-    cryptography
-    sdnotify
-    python-dateutil
-    pytz
-    packaging
-    freqtrade-client
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      ccxt
+      sqlalchemy
+      (python-telegram-bot.override { inherit (dedupedDeps) httpx; })
+      humanize
+      cachetools
+      ccxt.pinnedDeps.requests
+      dedupedDeps.httpx
+      ccxt.pinnedDeps.urllib3
+      ccxt.pinnedDeps.certifi
+      jsonschema
+      scipy
+      numpy
+      pandas
+      bottleneck
+      numexpr
+      ta-lib
+      ft-pandas-ta
+      technical
+      tabulate
+      (pycoingecko.override { inherit (ccxt.pinnedDeps) requests; })
+      python-rapidjson
+      orjson
+      jinja2
+      questionary
+      prompt-toolkit
+      joblib
+      cloudpickle
+      rich
+      pyarrow
+      dedupedDeps.fastapi
+      pydantic
+      pyjwt
+      websockets
+      uvicorn
+      psutil
+      schedule
+      janus
+      ast-comments
+      aiofiles
+      ccxt.pinnedDeps.aiohttp
+      cryptography
+      sdnotify
+      python-dateutil
+      pytz
+      packaging
+      freqtrade-client
+    ]
+    ++ lib.optionals withPlot finalAttrs.passthru.optional-dependencies.plot
+    ++ lib.optionals withFreqAI finalAttrs.passthru.optional-dependencies.freqAI
+    ++ lib.optionals withFreqAIRL finalAttrs.passthru.optional-dependencies.freqAIRL
+    ++ lib.optionals withHyperopt finalAttrs.passthru.optional-dependencies.hyperopt;
+  optional-dependencies = with python3Packages; {
+    plot = [ plotly ];
+    freqAI = [
+      scikit-learn
+      joblib
+      lightgbm
+      xgboost
+      tensorboard
+      datasieve
+    ];
+    freqAIRL = [
+      torch
+      gymnasium
+      stable-baselines3
+      sb3-contrib
+      tqdm
+    ];
+    hyperopt = [
+      scikit-learn
+      filelock
+      optuna
+      cmaes
+    ];
+  };
   postInstall = lib.optionalString withFreqUI ''
     # https://github.com/freqtrade/freqtrade/blob/064e67c42af3c4026d123990f992ac42f7ee3cde/freqtrade/commands/deploy_commands.py#L117
     ln -s ${frequi} $out/${python3Packages.python.sitePackages}/freqtrade/rpc/api_server/ui/installed
