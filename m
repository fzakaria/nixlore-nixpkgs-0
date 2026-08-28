From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-diff-rs: init at 0-unstable-2026-08-22
Date: Fri, 28 Aug 2026 21:01:01 +0000
Message-ID: <557508.patch.b0691be76c07@nixpkgs.nixlore.dev>
In-Reply-To: <557508@nixpkgs.nixlore.dev>
References: <557508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557508/commits/b0691be76c07df4efda69d18de34367419510645
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-diff-rs/package.nix | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-diff-rs/package.nix

diff --git a/pkgs/by-name/ni/nix-diff-rs/package.nix b/pkgs/by-name/ni/nix-diff-rs/package.nix
new file mode 100644
index 000000000000..5f274dd7096e
--- /dev/null
+++ b/pkgs/by-name/ni/nix-diff-rs/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage {
+  pname = "nix-diff-rs";
+  version = "0-unstable-2026-08-22";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Mic92";
+    repo = "nix-diff-rs";
+    rev = "bc31a21022671f257285f9443cc9d595a079efbc";
+    hash = "sha256-3lOJ6E2HY865uhmDcCeM1pdtTFVq5vw/1erQrmjQ0cc=";
+  };
+
+  cargoHash = "sha256-DPHxOPBllnO6fyIRRElPo8WgZEWXL2Dq7qR4ePxiaH4=";
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error";
+
+  nativeCheckInputs = [ nix ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch"
+    ];
+  };
+
+  meta = {
+    description = "Explain why two Nix derivations differ";
+    homepage = "https://github.com/Mic92/nix-diff-rs";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      me-and
+      mic92
+    ];
+    mainProgram = "nix-diff";
+  };
+}
