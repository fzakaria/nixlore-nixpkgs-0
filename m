From: "Mukunda Katta" <mukunda.vjcs6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{agent-budget,bedrock-ops,embspec}: init at 0.1.0
Date: Sat, 09 May 2026 20:26:19 +0000
Message-ID: <518492.patch.264c0bc68df5@nixpkgs.nixlore.dev>
In-Reply-To: <518492@nixpkgs.nixlore.dev>
References: <518492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518492/commits/264c0bc68df56c90128e349d5314119d4ae33ce2
X-GitHub-Login: MukundaKatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three new Python packages from the @mukundakatta agent-stack:

* agent-budget   — production retry/budget primitive for LLM and agent
                   calls; cost cap, per-attempt events, adversarial-loop
                   detection. Pure stdlib at runtime, no deps.
* bedrock-ops    — production-grade boto3 toolkit for AWS Bedrock; case-
                   insensitive throttle retry, full TokenUsage including
                   cache fields, capability lookup, PII-safe Guardrails
                   wrapper. Depends on boto3 + botocore.
* embspec        — embedding pipeline ops + drift detection for production
                   RAG; IndexManifest version assertions, Drift-Adapter
                   linear migration helper, neighbor-stability eval.
                   Depends on numpy.

All three are pure-Python noarch packages, Apache-2.0, with Python 3.10+
support. Source is the GitHub Release sdist; uv-build backend (matches
existing pkgs/development/python-modules/aio-pika pattern).

Also adds mukundakatta to maintainers/maintainer-list.nix.

Note: I do not have nix installed locally and could not run nix-build to
verify the derivations. Reviewers, please flag any convention slips and
I'll iterate. Each derivation skips doCheck (upstream tests are not in
the sdist) and relies on pythonImportsCheck.
---
 maintainers/maintainer-list.nix               |  6 ++
 .../python-modules/agent-budget/default.nix   | 53 +++++++++++++++++
 .../python-modules/bedrock-ops/default.nix    | 49 ++++++++++++++++
 .../python-modules/embspec/default.nix        | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++
 5 files changed, 172 insertions(+)
 create mode 100644 pkgs/development/python-modules/agent-budget/default.nix
 create mode 100644 pkgs/development/python-modules/bedrock-ops/default.nix
 create mode 100644 pkgs/development/python-modules/embspec/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a546da93b463..ab3553c55e42 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18736,6 +18736,12 @@
     githubId = 220262;
     name = "Ion Mudreac";
   };
+  mukundakatta = {
+    email = "mukunda.vjcs6@gmail.com";
+    github = "MukundaKatta";
+    githubId = 99349238;
+    name = "Mukunda Katta";
+  };
   mulatta = {
     email = "seungwon@mulatta.io";
     github = "mulatta";
diff --git a/pkgs/development/python-modules/agent-budget/default.nix b/pkgs/development/python-modules/agent-budget/default.nix
new file mode 100644
index 000000000000..137b67507cb6
--- /dev/null
+++ b/pkgs/development/python-modules/agent-budget/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+  pythonOlder,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "agent-budget";
+  version = "0.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchurl {
+    url = "https://github.com/MukundaKatta/agent-budget/releases/download/v${version}/agent_budget-${version}.tar.gz";
+    hash = "sha256-xql6X9NdcbwG8771ql8xOyeZFKn0UN0E3uOQQrNp54w=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.7,<0.12.0" uv_build
+  '';
+
+  build-system = [ uv-build ];
+
+  # Pure stdlib at runtime — no `dependencies` list needed.
+
+  pythonImportsCheck = [ "agent_budget" ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Production retry/budget primitive for LLM and agent calls with adversarial-loop detection";
+    longDescription = ''
+      The retry/budget primitive ``tenacity`` isn't, with the three things
+      that matter for production LLM-shaped work: cost cap, structured
+      per-attempt events, and adversarial-loop detection.
+
+      Wraps any callable with cost cap, attempts cap, wall-clock cap,
+      exponential backoff (clamped to remaining wall-clock), exception
+      classification (retry_on / fatal_on / unknown), structured AttemptEvent
+      lifecycle hooks, and adversarial-loop detection via error
+      fingerprinting that catches the retry-amplification class of bug from
+      Instructor #2056. Zero runtime dependencies.
+    '';
+    homepage = "https://github.com/MukundaKatta/agent-budget";
+    changelog = "https://github.com/MukundaKatta/agent-budget/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mukundakatta ];
+  };
+}
diff --git a/pkgs/development/python-modules/bedrock-ops/default.nix b/pkgs/development/python-modules/bedrock-ops/default.nix
new file mode 100644
index 000000000000..ff25ceb14b54
--- /dev/null
+++ b/pkgs/development/python-modules/bedrock-ops/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  boto3,
+  botocore,
+  buildPythonPackage,
+  fetchurl,
+  pythonOlder,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "bedrock-ops";
+  version = "0.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchurl {
+    url = "https://github.com/MukundaKatta/bedrock-ops/releases/download/v${version}/bedrock_ops-${version}.tar.gz";
+    hash = "sha256-DT7hBt3GM1/XL6o8BUMXOqTxbR0MNGBt9zpdPfzrMEY=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.7,<0.12.0" uv_build
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    boto3
+    botocore
+  ];
+
+  pythonImportsCheck = [ "bedrock_ops" ];
+
+  # Tests require boto3 mocking with moto and live AWS-shape fixtures; the
+  # upstream tests exist but are not part of the sdist. Skip CheckHook;
+  # rely on pythonImportsCheck.
+  doCheck = false;
+
+  meta = {
+    description = "Production-grade boto3 toolkit for AWS Bedrock with typed retry, capability lookup, and PII-safe Guardrails";
+    homepage = "https://github.com/MukundaKatta/bedrock-ops";
+    changelog = "https://github.com/MukundaKatta/bedrock-ops/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mukundakatta ];
+  };
+}
diff --git a/pkgs/development/python-modules/embspec/default.nix b/pkgs/development/python-modules/embspec/default.nix
new file mode 100644
index 000000000000..15b54c218c83
--- /dev/null
+++ b/pkgs/development/python-modules/embspec/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+  numpy,
+  pythonOlder,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "embspec";
+  version = "0.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchurl {
+    url = "https://github.com/MukundaKatta/embspec/releases/download/v${version}/embspec-${version}.tar.gz";
+    hash = "sha256-8D2PBdnMTn21CDgKokU86gNKL21ZcN/Mq8NDwJ+sXqU=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.7,<0.12.0" uv_build
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "embspec" ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Embedding pipeline ops and drift detection for production RAG";
+    longDescription = ''
+      Three primitives that close the embedding-pipeline-ops gap left between
+      Evidently (tabular-ML drift heritage), Phoenix (full observability
+      platform), and the Drift-Adapter paper (research code):
+
+      * IndexManifest + embed_assert decorator: fail fast on encoder/index
+        version drift.
+      * DriftAdapter: linear least-squares adapter that recovers 95-99%
+        retrieval after embedding-model swap without re-encoding the corpus
+        (Vejendla 2025, arXiv:2509.23471).
+      * neighbor_stability(): pure function comparing two retrievers on a
+        frozen probe set; reports overlap, Jaccard, regressions, and a
+        deploy-safety verdict.
+    '';
+    homepage = "https://github.com/MukundaKatta/embspec";
+    changelog = "https://github.com/MukundaKatta/embspec/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mukundakatta ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6764c6b7795e..5019077b952c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -140,6 +140,8 @@ self: super: with self; {
 
   agate-sql = callPackage ../development/python-modules/agate-sql { };
 
+  agent-budget = callPackage ../development/python-modules/agent-budget { };
+
   agent-client-protocol = callPackage ../development/python-modules/agent-client-protocol { };
 
   agent-py = callPackage ../development/python-modules/agent-py { };
@@ -1968,6 +1970,8 @@ self: super: with self; {
 
   bech32 = callPackage ../development/python-modules/bech32 { };
 
+  bedrock-ops = callPackage ../development/python-modules/bedrock-ops { };
+
   beetcamp = callPackage ../development/python-modules/beetcamp { };
 
   beets = callPackage ../development/python-modules/beets {
@@ -5010,6 +5014,8 @@ self: super: with self; {
 
   embreex = callPackage ../development/python-modules/embreex { };
 
+  embspec = callPackage ../development/python-modules/embspec { };
+
   emcee = callPackage ../development/python-modules/emcee { };
 
   emoji = callPackage ../development/python-modules/emoji { };
