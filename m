From: "Aubrey Taylor" <aubrey@hall.ly>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] manpages-l10n: init at 4.30.2
Date: Wed, 03 Jun 2026 02:34:21 +0000
Message-ID: <527380.patch.7f6f73d6f704@nixpkgs.nixlore.dev>
In-Reply-To: <527380@nixpkgs.nixlore.dev>
References: <527380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527380/commits/7f6f73d6f70497416533185107a4ba2aa37a0f96
X-GitHub-Login: Sanae6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manpages-l10n/package.nix | 46 +++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ma/manpages-l10n/package.nix

diff --git a/pkgs/by-name/ma/manpages-l10n/package.nix b/pkgs/by-name/ma/manpages-l10n/package.nix
new file mode 100644
index 000000000000..b1798c2f6b7c
--- /dev/null
+++ b/pkgs/by-name/ma/manpages-l10n/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  fetchFromGitLab,
+  po4a,
+  gettext,
+  perl,
+  nix-update-script,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "manpages-l10n";
+  version = "4.30.2";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "manpages-l10n-team";
+    repo = "manpages-l10n";
+    tag = finalAttrs.version;
+    hash = "sha256-M1Br3+S6UEQUKV3kZOvkMat53khzdObQyTYX+E+lmtM=";
+  };
+
+  nativeBuildInputs = [
+    po4a
+    gettext
+    perl
+  ];
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "manpages-l10n";
+    description = "Translation of manpages";
+    homepage = "https://manpages-l10n-team.pages.debian.net/manpages-l10n/";
+    changelog = "https://salsa.debian.org/manpages-l10n-team/manpages-l10n/-/releases/${finalAttrs.version}";
+    license = [ lib.licenses.gpl3Only ];
+    maintainers = with lib.maintainers; [ sanae6 ];
+  };
+})
