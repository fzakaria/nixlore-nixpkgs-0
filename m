From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wl-vapi-gen: init at 1.0.0
Date: Sat, 27 Jun 2026 00:33:28 +0000
Message-ID: <535870.patch.27708242b79c@nixpkgs.nixlore.dev>
In-Reply-To: <535870@nixpkgs.nixlore.dev>
References: <535870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535870/commits/27708242b79c67b0ec2565f78d217b9a02828c83
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-vapi-gen/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/wl/wl-vapi-gen/package.nix

diff --git a/pkgs/by-name/wl/wl-vapi-gen/package.nix b/pkgs/by-name/wl/wl-vapi-gen/package.nix
new file mode 100644
index 000000000000..514e89bdb549
--- /dev/null
+++ b/pkgs/by-name/wl/wl-vapi-gen/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  python3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wl-vapi-gen";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "kotontrion";
+    repo = "wl-vapi-gen";
+    tag = finalAttrs.version;
+    hash = "sha256-XdgYmxW0ndH6szq7VJ+XQEnWKHCyaWoBwEQREZnTm98=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+  ];
+
+  patchPhase = ''
+    patchShebangs wl-vapi-gen.py
+  '';
+
+  meta = {
+    description = "Generate vala bindings for wayland protocols";
+    homepage = "https://github.com/kotontrion/wl-vapi-gen";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ passivelemon ];
+    platforms = lib.platforms.linux;
+  };
+})
