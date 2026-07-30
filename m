From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcom-diag: init at unstable-2026-04-18
Date: Thu, 30 Jul 2026 13:11:04 +0000
Message-ID: <547398.patch.5e73665472f6@nixpkgs.nixlore.dev>
In-Reply-To: <547398@nixpkgs.nixlore.dev>
References: <547398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547398/commits/5e73665472f670cffdec89027b844a54611a2e6a
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcom-diag/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/qc/qcom-diag/package.nix

diff --git a/pkgs/by-name/qc/qcom-diag/package.nix b/pkgs/by-name/qc/qcom-diag/package.nix
new file mode 100644
index 000000000000..862f722b4530
--- /dev/null
+++ b/pkgs/by-name/qc/qcom-diag/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  qrtr,
+  systemdLibs,
+  lib,
+  fetchpatch,
+}:
+stdenv.mkDerivation {
+  pname = "qcom-diag";
+  version = "unstable-2026-04-18";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "diag";
+    rev = "23c12c167e93215853af4e59c021551767f6fec8";
+    hash = "sha256-rDtXNYwXzd29iTv6ZXobX7WfTRruT6jGT7TQUIgiZPY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # https://github.com/linux-msm/diag/pull/25
+    (fetchpatch {
+      name = "ssid-null-deref.patch";
+      url = "https://github.com/linux-msm/diag/commit/809dcac76b534f5908437bc096e3712be4cf26a8.patch";
+      hash = "sha256-NCiUlwP5/SJ1Zp17+nADccSysAof5MfqEe1MRTuNB/c=";
+    })
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    qrtr
+    systemdLibs
+  ];
+
+  installFlags = [
+    "prefix=/"
+    "DESTDIR=$(out)"
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    description = "Routing of diagnostics related messages between host and various Qualcomm subsystems";
+    homepage = "https://github.com/linux-msm/diag";
+    license = lib.licenses.bsd3;
+    platforms = [
+      "aarch64-linux"
+    ];
+  };
+}
