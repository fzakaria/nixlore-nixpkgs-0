From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhuffle: init at 0.4.0
Date: Mon, 07 Sep 2026 10:20:03 +0000
Message-ID: <560825.patch.f66bdc8516ff@nixpkgs.nixlore.dev>
In-Reply-To: <560825@nixpkgs.nixlore.dev>
References: <560825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560825/commits/f66bdc8516ffd9c0090be53d9acb6de4384bc25d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhuffle/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/rh/rhuffle/package.nix

diff --git a/pkgs/by-name/rh/rhuffle/package.nix b/pkgs/by-name/rh/rhuffle/package.nix
new file mode 100644
index 000000000000..60de2e35beeb
--- /dev/null
+++ b/pkgs/by-name/rh/rhuffle/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  gitMinimal,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rhuffle";
+  version = "0.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ctylim";
+    repo = "rhuffle";
+    tag = finalAttrs.version;
+    hash = "sha256-daA5MzSCtBe8NK5tvCv6GjrkjdQtHMUsDyuC2Jisb9Y=";
+  };
+
+  cargoHash = "sha256-SMGT/vfU6rVluRQm1ztFP3OJz853XQZhn+eB3TbniKo=";
+
+  nativeBuildInputs = [
+    gitMinimal
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Line shuffler for huge text file which does not fit in memory";
+    homepage = "https://github.com/ctylim/rhuffle";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "rhuffle";
+  };
+})
