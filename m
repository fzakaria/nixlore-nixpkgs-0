From: "Matias Zwinger" <matias@zwinger.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talos-bootstrap: init
Date: Thu, 26 Feb 2026 13:00:02 +0000
Message-ID: <494360.patch.40f9490b362e@nixpkgs.nixlore.dev>
In-Reply-To: <494360@nixpkgs.nixlore.dev>
References: <494360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494360/commits/40f9490b362eb7a9bbc41ed3192776035a39e521
X-GitHub-Login: mk3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talos-bootstrap/package.nix | 51 +++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ta/talos-bootstrap/package.nix

diff --git a/pkgs/by-name/ta/talos-bootstrap/package.nix b/pkgs/by-name/ta/talos-bootstrap/package.nix
new file mode 100644
index 000000000000..19d4d61f7d0d
--- /dev/null
+++ b/pkgs/by-name/ta/talos-bootstrap/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  python3,
+  talosctl,
+  kubernetes-helm,
+  fluxcd,
+  kubectl,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "talos-bootstrap";
+  version = "0-unstable-2026-02-26";
+
+  pyproject = true;
+  build-system = [ python3.pkgs.setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "twelho";
+    repo = "talos-bootstrap";
+    rev = "9c828e440c99e571cfe5885df5279d47f41494a1";
+    hash = "sha256-wxQgy2eTor0B+lN3mTT/r4bAKSxmIlyxa0iqqgyLI6Y=";
+  };
+
+  dependencies =
+    with python3.pkgs;
+    [
+      python-gnupg
+      pyyaml
+      requests
+      schema
+    ]
+    ++ [
+      talosctl
+      kubernetes-helm
+      fluxcd
+      kubectl
+    ];
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    description = "Bootstrap a provisioned Talos Linux cluster";
+    homepage = "https://github.com/twelho/talos-bootstrap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mkez ];
+    mainProgram = "bootstrap";
+  };
+}
