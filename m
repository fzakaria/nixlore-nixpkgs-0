From: "takeokunn" <bararararatty@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] runn: init at 1.2.0
Date: Sat, 03 Jan 2026 06:43:39 +0000
Message-ID: <476515.patch.ef9d6a672264@nixpkgs.nixlore.dev>
In-Reply-To: <476515@nixpkgs.nixlore.dev>
References: <476515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476515/commits/ef9d6a672264390934750777be043feeecd08445
X-GitHub-Login: takeokunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scenario-based testing tool for APIs, databases, and more.

https://github.com/k1LoW/runn
---
 pkgs/by-name/ru/runn/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ru/runn/package.nix

diff --git a/pkgs/by-name/ru/runn/package.nix b/pkgs/by-name/ru/runn/package.nix
new file mode 100644
index 000000000000..bb8bab72812c
--- /dev/null
+++ b/pkgs/by-name/ru/runn/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "runn";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "k1LoW";
+    repo = "runn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rwKz/jFkmB7F4CoeRPgCBCvls3ovEdp907G3NzcY9tY=";
+  };
+
+  vendorHash = "sha256-XFPiTyOoFfbfkhE/UekulsUc2lwoVJskO8ZxcBmiOU0=";
+
+  subPackages = [ "cmd/runn" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/k1LoW/runn/version.Version=${finalAttrs.version}"
+  ];
+
+  # Tests require external services (PostgreSQL, MySQL, Chrome, gRPC)
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scenario-based testing tool for APIs, databases, and more";
+    homepage = "https://github.com/k1LoW/runn";
+    changelog = "https://github.com/k1LoW/runn/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ takeokunn ];
+    mainProgram = "runn";
+  };
+})
