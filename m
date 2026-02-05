From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] graphify: fix child interpreter dependency discovery
Date: Thu, 05 Feb 2026 16:52:13 +0000
Message-ID: <487343.patch.e088820fd246@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/e088820fd2465b17b6954a18aa0c128a517db0a8
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`graphify update`, `extract`, `cluster-only` and `label` re-exec the
interpreter as `python -m graphify` with PYTHONHASHSEED=0 to get
deterministic clustering. The child interpreter is the bare python3 and
fails with "No module named graphify". Provide it with the graphify
package and its dependencies through PYTHONPATH.

Assisted-by: OpenCode (GPT-5.6 Luna)
Assisted-by: claude-opus-5-5
---
 pkgs/by-name/gr/graphify/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gr/graphify/package.nix b/pkgs/by-name/gr/graphify/package.nix
index b8332a95533b..43bbb326ff1d 100644
--- a/pkgs/by-name/gr/graphify/package.nix
+++ b/pkgs/by-name/gr/graphify/package.nix
@@ -118,6 +118,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "graphify" ];
 
+  # `graphify update|extract|cluster-only|label` re-exec the interpreter (`python -m graphify`)
+  # with PYTHONHASHSEED=0. The child interpreter needs the graphify package
+  # and its dependencies.
+  makeWrapperArgs = [
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    "${placeholder "out"}/${python3.sitePackages}:${python3Packages.makePythonPath finalAttrs.propagatedBuildInputs}"
+  ];
+
   # The attribute and the command are `graphify`, but upstream publishes the
   # distribution as `graphifyy`. pythonMetadataCheckPhase resolves the
   # distribution by `pname`, so it cannot find it:
