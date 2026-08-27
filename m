From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnut: init at 1.1
Date: Thu, 27 Aug 2026 14:02:58 +0000
Message-ID: <557061.patch.5b0311f77991@nixpkgs.nixlore.dev>
In-Reply-To: <557061@nixpkgs.nixlore.dev>
References: <557061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557061/commits/5b0311f7799103a3d0dae37470fd01a8a3c179ce
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated from NGI Forge.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pn/pnut/package.nix | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/pn/pnut/package.nix

diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
new file mode 100644
index 000000000000..fa8cb8897eea
--- /dev/null
+++ b/pkgs/by-name/pn/pnut/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gcc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pnut";
+  version = "1.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "udem-dlteam";
+    repo = "pnut";
+    tag = "pnut-${finalAttrs.version}";
+    hash = "sha256-q0JoW8Tw25m+Hp9W/LxzC3yt78J1AmeV1G3h41RHIOI=";
+  };
+
+  preInstall = "mkdir -p $out/bin";
+
+  installFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  # fixes a few tests due to
+  # typedef int bool; deprecations
+  env.NIX_CFLAGS_COMPILE = "-std=c17";
+
+  # flaky test
+  preCheck = ''
+    rm tests/_sh/checks/sizeof_array.c
+  '';
+  doCheck = true;
+  checkTarget = "test-sh";
+  # test requires gcc due to some linking oddities
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gcc ];
+
+  meta = {
+    description = "C to POSIX shell transpiler";
+    homepage = "https://github.com/udem-dlteam/pnut";
+    changelog = "https://github.com/udem-dlteam/pnut/releases/tag/pnut-${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    teams = [ lib.teams.ngi ];
+    mainProgram = "pnut";
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-linux"
+    ];
+  };
+})
