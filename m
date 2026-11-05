From: =?utf-8?b?R2VvZmZyZXkg4oCcRnJvZ2V5ZeKAnSBQcmV1ZCdob21tZQ==?= <geoffrey@frogeye.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knockd: init at 0.8
Date: Thu, 05 Nov 2026 13:35:02 +0000
Message-ID: <583614.patch.96a457dd25ad@nixpkgs.nixlore.dev>
In-Reply-To: <583614@nixpkgs.nixlore.dev>
References: <583614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583614/commits/96a457dd25adf5ef288eeb04532f77e4114d23ea
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knockd/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/kn/knockd/package.nix

diff --git a/pkgs/by-name/kn/knockd/package.nix b/pkgs/by-name/kn/knockd/package.nix
new file mode 100644
index 000000000000..93884774ac9e
--- /dev/null
+++ b/pkgs/by-name/kn/knockd/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libpcap,
+  autoreconfHook,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "knockd";
+  version = "0.8";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "jvinet";
+    repo = "knock";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-GOg6wovyr6J5qHm5EsOxrposFtwwx/FyJs7g0dagFmk=";
+  };
+
+  buildInputs = [ libpcap ];
+  nativeBuildInputs = [ autoreconfHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Port-knocking server/client.";
+    homepage = "https://github.com/jvinet/knock";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ geoffreyfrogeye ];
+    mainProgram = "knock";
+    platforms = lib.platforms.all;
+  };
+})
