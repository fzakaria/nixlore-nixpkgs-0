From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sculpin4: init at 4.0.0-alpha2
Date: Mon, 07 Sep 2026 11:10:30 +0000
Message-ID: <560840.patch.faec0966f1d4@nixpkgs.nixlore.dev>
In-Reply-To: <560840@nixpkgs.nixlore.dev>
References: <560840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560840/commits/faec0966f1d447e910f1accd20ae5f33ed44c78a
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sculpin4/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/sc/sculpin4/package.nix

diff --git a/pkgs/by-name/sc/sculpin4/package.nix b/pkgs/by-name/sc/sculpin4/package.nix
new file mode 100644
index 000000000000..22c7f73c8c0c
--- /dev/null
+++ b/pkgs/by-name/sc/sculpin4/package.nix
@@ -0,0 +1,33 @@
+{
+  fetchFromGitHub,
+  lib,
+  php,
+  php85,
+}:
+
+php.buildComposerProject2 rec {
+  __structuredAttrs = true;
+
+  pname = "sculpin4";
+  version = "4.0.0-alpha2";
+
+  src = fetchFromGitHub {
+    owner = "sculpin";
+    repo = "sculpin";
+    tag = version;
+    hash = "sha256-2ZyV889Sk0xrBjjPUtVS06kDSN+AgLz+dqFDKk3hEH0=";
+  };
+
+  php = php85;
+
+  vendorHash = "sha256-WbvXS5ZJg9V0UGglkMiOS5pnztDE3gUxpkflMpSUbi4=";
+
+  meta = {
+    description = "PHP static site generator";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/sculpin/sculpin";
+    maintainers = with lib.maintainers; [ opdavies ];
+    inherit (php.meta) platforms;
+    mainProgram = "sculpin";
+  };
+}
