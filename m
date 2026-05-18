From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dnsi: init at 0.2.0
Date: Mon, 18 May 2026 04:36:00 +0000
Message-ID: <521435.patch.38a3008d08b7@nixpkgs.nixlore.dev>
In-Reply-To: <521435@nixpkgs.nixlore.dev>
References: <521435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521435/commits/38a3008d08b7991edadf8c12404c97d049a48573
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsi/package.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnsi/package.nix

diff --git a/pkgs/by-name/dn/dnsi/package.nix b/pkgs/by-name/dn/dnsi/package.nix
new file mode 100644
index 000000000000..1779c0c4f051
--- /dev/null
+++ b/pkgs/by-name/dn/dnsi/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dnsi";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NLnetLabs";
+    repo = "dnsi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HWYn3IHUoH3248ZGCU9JKO3BALZqxiaNX1Q2+bHjw0A=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  cargoHash = "sha256-uIW7EDL2ulg6qDizjw5iHtc5HqyEZDBoXJxWHZOmoqo=";
+
+  postInstall = ''
+    installManPage doc/*.1
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line tool to investigate the Domain Name System";
+    mainProgram = "dnsi";
+    homepage = "https://nlnetlabs.nl/projects/domain/dnsi/";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
