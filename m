From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] textual-speedups: init at 0.2.1
Date: Sat, 13 Dec 2025 00:23:31 +0000
Message-ID: <470305.patch.553db6edabb9@nixpkgs.nixlore.dev>
In-Reply-To: <470305@nixpkgs.nixlore.dev>
References: <470305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470305/commits/553db6edabb9a25fb9d875648cb3d750e3e49ec8
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: I2617c16050098c675a7d1cbe29194a326a6a6964
---
 .../textual-speedups/default.nix              | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-speedups/default.nix

diff --git a/pkgs/development/python-modules/textual-speedups/default.nix b/pkgs/development/python-modules/textual-speedups/default.nix
new file mode 100644
index 000000000000..979dab418e53
--- /dev/null
+++ b/pkgs/development/python-modules/textual-speedups/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+buildPythonPackage rec {
+  pname = "textual-speedups";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "willmcgugan";
+    repo = "textual-speedups";
+    rev = "v${version}";
+    hash = "sha256-zsDA8qPpeiOlmL18p4pItEgXQjgrQEBVRJazrGJT9Bw=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-Bz4ocEziOlOX4z5F9EDry99YofeGyxL/6OTIf/WEgK4=";
+  };
+
+  meta = with lib; {
+    description = "Implements some of Textual's classes in Rust, which should make Textual apps faster";
+    homepage = "https://github.com/willmcgugan/textual-speedups";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shikanime ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 55175c414609..0aff53bc86f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9620,6 +9620,8 @@ self: super: with self; {
 
   mistral-common = callPackage ../development/python-modules/mistral-common { };
 
+  mistralai = callPackage ../development/python-modules/mistralai { };
+
   mistune = callPackage ../development/python-modules/mistune { };
 
   mitmproxy = callPackage ../development/python-modules/mitmproxy { };
