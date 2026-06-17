From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnmon: init at 0.3.4
Date: Wed, 17 Jun 2026 10:56:47 +0000
Message-ID: <532619.patch.339fd8041102@nixpkgs.nixlore.dev>
In-Reply-To: <532619@nixpkgs.nixlore.dev>
References: <532619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532619/commits/339fd804110234f34ea4561a11fd6f5481076347
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnmon/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/rn/rnmon/package.nix

diff --git a/pkgs/by-name/rn/rnmon/package.nix b/pkgs/by-name/rn/rnmon/package.nix
new file mode 100644
index 000000000000..b14cb478278c
--- /dev/null
+++ b/pkgs/by-name/rn/rnmon/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rnmon";
+  version = "0.3.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lbatalha";
+    repo = "rnmon";
+    tag = finalAttrs.version;
+    hash = "sha256-3ou2F8ePKzh6g63X0l9iX1fTSVe9misGBkPlCUEWpiU=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    pyyaml
+    requests
+    rns
+  ];
+
+  pythonImportsCheck = [
+    "rnmon"
+  ];
+
+  # No tests in the repository
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "RNS Monitoring Agent";
+    homepage = "https://github.com/lbatalha/rnmon";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "rnmon";
+  };
+})
