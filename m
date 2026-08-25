From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clap-validator: init at 0.4.1
Date: Tue, 25 Aug 2026 10:52:23 +0000
Message-ID: <556369.patch.409e0dcf222e@nixpkgs.nixlore.dev>
In-Reply-To: <556369@nixpkgs.nixlore.dev>
References: <556369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556369/commits/409e0dcf222e57d23e33afb6a83378a00f88b8b8
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repository: https://github.com/free-audio/clap-validator
---
 pkgs/by-name/cl/clap-validator/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/cl/clap-validator/package.nix

diff --git a/pkgs/by-name/cl/clap-validator/package.nix b/pkgs/by-name/cl/clap-validator/package.nix
new file mode 100644
index 000000000000..b1ca4246610b
--- /dev/null
+++ b/pkgs/by-name/cl/clap-validator/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "clap-validator";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "free-audio";
+    repo = "clap-validator";
+    rev = finalAttrs.version;
+    hash = "sha256-4GmmZIMRoPUEbsT34iCaOWRhYmhMonF9BXnc/rFQV0M=";
+  };
+
+  cargoHash = "sha256-m6VebZM8jVm22Xk8URpHF+UAHOJWYC74Ha3bpFuz1VU=";
+
+  checkFlags = [
+    # Disabled failing tests because the test plugins expect a directory layout
+    # not present in the build environment and therefore failed to build.
+    "--skip=fuzz_clack_effect"
+    "--skip=fuzz_clack_synth"
+    "--skip=validate_clack_effect"
+    "--skip=validate_clack_synth"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    changelog = "https://github.com/free-audio/clap-validator/releases/tag/${finalAttrs.version}";
+    description = "Development tooling for validation of CLAP audio plugins";
+    homepage = "https://github.com/free-audio/clap-validator";
+    license = lib.licenses.mit;
+    mainProgram = "clap-validator";
+    maintainers = [ lib.maintainers.ginkogruen ];
+  };
+})
