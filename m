From: "Angel Bulfone" <mbulfone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nitro: init at 0.3
Date: Tue, 09 Sep 2025 04:04:02 +0000
Message-ID: <441378.patch.da83d967c347@nixpkgs.nixlore.dev>
In-Reply-To: <441378@nixpkgs.nixlore.dev>
References: <441378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441378/commits/da83d967c3477a790a9146399f2b04533462453a
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[nitro](https://github.com/leahneukirchen/nitro) is a very
lightweight and portable process supervisor to manage either
system- or user-level daemons and state, even in constrained
environments.
---
 pkgs/by-name/ni/nitro/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ni/nitro/package.nix

diff --git a/pkgs/by-name/ni/nitro/package.nix b/pkgs/by-name/ni/nitro/package.nix
new file mode 100644
index 000000000000..6041324e2d7c
--- /dev/null
+++ b/pkgs/by-name/ni/nitro/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nitro";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    owner = "leahneukirchen";
+    repo = "nitro";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RabBawI3qXJwsbHpfuSEBM3n0RQ+Rk7kW8tHHcIIJJI=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Compile with size optimisations for minimal targets
+  buildFlags = lib.optionalString stdenv.hostPlatform.isStatic "tiny";
+  installPhase = ''
+    runHook preInstall
+    installBin nitro nitroctl
+
+    mv halt.8 nitro-halt.8
+    installManPage nitro.8 nitro-halt.8 nitroctl.1
+    runHook postInstall
+  '';
+
+  meta = {
+    mainProgram = "nitro";
+    description = "Tiny but flexible init system and process supervisor";
+    homepage = "https://github.com/leahneukirchen/nitro";
+    changelog = "https://raw.githubusercontent.com/leahneukirchen/nitro/refs/tags/v${finalAttrs.version}/NEWS.md";
+    maintainers = [ lib.maintainers.boomshroom ];
+    license = lib.licenses.bsd0;
+    platforms = lib.platforms.linux;
+  };
+})
