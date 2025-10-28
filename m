From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam-ssh-agent: init at 0.9.5
Date: Tue, 28 Oct 2025 17:52:53 +0000
Message-ID: <456506.patch.feb3a56a0f1f@nixpkgs.nixlore.dev>
In-Reply-To: <456506@nixpkgs.nixlore.dev>
References: <456506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456506/commits/feb3a56a0f1f1e911664c533c96a3c1a3ac1a205
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam-ssh-agent/package.nix | 46 +++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pa/pam-ssh-agent/package.nix

diff --git a/pkgs/by-name/pa/pam-ssh-agent/package.nix b/pkgs/by-name/pa/pam-ssh-agent/package.nix
new file mode 100644
index 000000000000..edcc1a81c42a
--- /dev/null
+++ b/pkgs/by-name/pa/pam-ssh-agent/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pam,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pam-ssh-agent";
+  version = "0.9.5";
+
+  src = fetchFromGitHub {
+    owner = "nresare";
+    repo = "pam-ssh-agent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-33dM0+FTdT9IMiE4rWr76c7f3ADZiKoYNTJhW4DoKwY=";
+  };
+
+  cargoHash = "sha256-eFKUKbraKvCuZiCCT0FURNqlJd8UPGr/+gO5hCfNj90=";
+
+  buildInputs = [
+    pam
+  ];
+
+  # tests are partially broken due to hardcoded paths
+  # (doesn't seem worth the effort to introduce patches)
+  doCheck = false;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "A PAM module that authenticates using the ssh-agent";
+    homepage = "https://github.com/nresare/pam-ssh-agent";
+    license = [
+      lib.licenses.asl20
+      lib.licenses.mit
+    ];
+    maintainers = with lib.maintainers; [
+      tmarkus
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
