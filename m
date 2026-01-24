From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cargo-maintained: init at 0.3.0
Date: Sat, 24 Jan 2026 10:08:55 +0000
Message-ID: <483312.patch.b1ad0aaac09a@nixpkgs.nixlore.dev>
In-Reply-To: <483312@nixpkgs.nixlore.dev>
References: <483312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483312/commits/b1ad0aaac09a89243e7532105da2f543e1a3b388
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ca/cargo-maintained/package.nix | 30 ++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-maintained/package.nix

diff --git a/pkgs/by-name/ca/cargo-maintained/package.nix b/pkgs/by-name/ca/cargo-maintained/package.nix
new file mode 100644
index 000000000000..157b4cb77709
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-maintained/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-maintained";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "JonathanWoollett-Light";
+    repo = "cargo-maintained";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-111yjFUV+o7vv5bYD8nxSWHOXOBnDEk36xze90wYuNg=";
+  };
+
+  cargoHash = "sha256-11vtc/CwV1aHeREzmzO8k1FcebbEp3FKMAJb0v2aQig=";
+
+  meta = {
+    description = "tool to check crates are up to date";
+    homepage = "https://github.com/JonathanWoollett-Light/cargo-maintained";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+    mainProgram = "cargo-maintained";
+  };
+})
