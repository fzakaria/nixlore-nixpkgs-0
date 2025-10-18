From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulsar-engine: init at 0.2.42
Date: Sat, 18 Oct 2025 21:28:38 +0000
Message-ID: <453332.patch.a941a9de44ce@nixpkgs.nixlore.dev>
In-Reply-To: <453332@nixpkgs.nixlore.dev>
References: <453332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453332/commits/a941a9de44cecf9afac51ddc0a525fc5ac795b83
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds https://github.com/Far-Beyond-Pulsar/Pulsar-Native.
---
 pkgs/by-name/pu/pulsar-engine/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pu/pulsar-engine/package.nix

diff --git a/pkgs/by-name/pu/pulsar-engine/package.nix b/pkgs/by-name/pu/pulsar-engine/package.nix
new file mode 100644
index 000000000000..e78b21423a76
--- /dev/null
+++ b/pkgs/by-name/pu/pulsar-engine/package.nix
@@ -0,0 +1,42 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  protobuf,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pulsar-engine";
+  version = "0.2.42";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Far-Beyond-Pulsar";
+    repo = "Pulsar-Native";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-choWvca4SPPL+c2rhKCgnJRSqWDrI/mUZDES+NrBmQE=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-3uS5LpKb8ibg9/JMx8NFOgjj7mvsUastTkHrpXJwDGs=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    protobuf
+  ];
+
+  meta = {
+    description = "Next-generation game engine built with GPUI";
+    homepage = "https://github.com/Far-Beyond-Pulsar/Pulsar-Native";
+    changelog = "https://github.com/Far-Beyond-Pulsar/Pulsar-Native/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.apsl20;
+    maintainers = with lib.maintainers; [ eveeifyeve ];
+  };
+})
