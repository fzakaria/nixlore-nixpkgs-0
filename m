From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/76] autopen: init at 0.2.0
Date: Thu, 27 Aug 2026 19:21:05 +0000
Message-ID: <557137.patch.914ae55ad8a7@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/914ae55ad8a70ecfb5b894fea2d2badf54e03bc8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autopen/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/au/autopen/package.nix

diff --git a/pkgs/by-name/au/autopen/package.nix b/pkgs/by-name/au/autopen/package.nix
new file mode 100644
index 000000000000..f64041893e8e
--- /dev/null
+++ b/pkgs/by-name/au/autopen/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  callPackage,
+  rustPlatform,
+  fetchFromGitHub,
+  capnproto,
+  autopen,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "autopen";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "emilazy";
+    repo = "autopen";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7/uAwpNNQByKAjrpr6R40dkVWg5t15bqLD4KJNT53wI=";
+  };
+
+  cargoHash = "sha256-baV0suVBCgV/gFnAD5uo6fpfQg/CYreyFgsiEGTmH3A=";
+
+  nativeBuildInputs = [
+    capnproto
+  ];
+
+  useNextest = true;
+
+  cargoTestFlags = [ "--max-fail=all" ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Cryptographic signing tool with an object‐capability interface";
+    homepage = "https://github.com/emilazy/autopen";
+    license = lib.licenses.blueOak100;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    teams = [ lib.teams.boot-security ];
+    mainProgram = "autopen";
+    platforms = lib.platforms.unix;
+  };
+})
