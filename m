From: "Patrick Rauscher" <prauscher@prauscher.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtl_wmbus: init at d2be82c
Date: Sun, 14 Dec 2025 10:24:41 +0000
Message-ID: <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
In-Reply-To: <470684@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684/commits/a868c5fdc77523374076bb59a9aabd442dca4db8
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl_wmbus/package.nix | 62 +++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/rt/rtl_wmbus/package.nix

diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
new file mode 100644
index 000000000000..0d49843d11bd
--- /dev/null
+++ b/pkgs/by-name/rt/rtl_wmbus/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pname = "rtl-wmbus";
+  version = "1.1.0";
+  src = fetchFromGitHub {
+    owner = "xaelsouth";
+    repo = "rtl-wmbus";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-T8cYRkj7w4nAtcPvDkpPTwbDPXUr1qYZtyDtTjHWDMA=";
+
+    # need to fetch revision from git
+    leaveDotGit = true;
+    postFetch = ''
+      # avoid having the whole .git-folder
+      substituteInPlace $out/Makefile --replace-fail "COMMIT_HASH?=\$(shell git log --pretty=format:'%H' -n 1)" "COMMIT_HASH:=$(git -C $out log --pretty=format:'%H' -n 1)"
+
+      rm -rf $out/.git
+    '';
+  };
+
+  # avoid reading the version from git to avoid fetching all tags
+  makeFlags = [
+    "TAG=${finalAttrs.version}"
+    "BRANCH="
+    "CHANGES="
+  ];
+
+  # make install would use /usr/bin
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp build/rtl_wmbus $out/bin
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Software defined receiver for Wireless-M-Bus with RTL-SDR";
+    homepage = "https://github.com/xaelsouth/rtl-wmbus";
+    license = lib.licenses.bsd2;
+    mainProgram = "rtl_wmbus";
+    maintainers = with lib.maintainers; [
+      prauscher
+    ];
+  };
+})
