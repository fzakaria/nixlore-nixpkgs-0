From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vercel-fx: init at 0.0.4
Date: Thu, 20 Aug 2026 12:47:22 +0000
Message-ID: <554687.patch.339ffa1bcd4a@nixpkgs.nixlore.dev>
In-Reply-To: <554687@nixpkgs.nixlore.dev>
References: <554687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554687/commits/339ffa1bcd4acae48cfb77d5d296965c3d257cec
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vercel-fx/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ve/vercel-fx/package.nix

diff --git a/pkgs/by-name/ve/vercel-fx/package.nix b/pkgs/by-name/ve/vercel-fx/package.nix
new file mode 100644
index 000000000000..857b30ef2689
--- /dev/null
+++ b/pkgs/by-name/ve/vercel-fx/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zig_0_16,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vercel-fx";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "vercel-labs";
+    repo = "fx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NeDAx55Ws3pZJeug8rYEFQaMI2Kf1Smz07nwhhiL+WM=";
+  };
+
+  nativeBuildInputs = [ zig_0_16.hook ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Coding agent harness and CLI";
+    homepage = "https://github.com/vercel-labs/fx";
+    changelog = "https://github.com/vercel-labs/fx/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "fx";
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+})
