From: "xZecora" <111700bh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turnstile: init at 0.1.11
Date: Wed, 22 Jul 2026 00:02:32 +0000
Message-ID: <544378.patch.f31ae362f310@nixpkgs.nixlore.dev>
In-Reply-To: <544378@nixpkgs.nixlore.dev>
References: <544378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544378/commits/f31ae362f3103a80cd4e03a43124125c7a415621
X-GitHub-Login: xZecora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turnstile/package.nix | 66 +++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/tu/turnstile/package.nix

diff --git a/pkgs/by-name/tu/turnstile/package.nix b/pkgs/by-name/tu/turnstile/package.nix
new file mode 100644
index 000000000000..ff974230800e
--- /dev/null
+++ b/pkgs/by-name/tu/turnstile/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  scdoc,
+  meson,
+  ninja,
+  pam,
+  dinitSupport ? true,
+  dinit,
+  runitSupport ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "turnstile";
+  version = "0.1.11";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "chimera-linux";
+    repo = "turnstile";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-94J+w0RHxzw7wS70LcpEzMvgevAqAwl0EtiANUmdRYU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    scdoc
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    scdoc
+    pam
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "get_option('prefix'), get_option('sysconfdir'), 'turnstile'" "'/etc', 'turnstile'"
+  ''
+  + lib.optionalString dinitSupport ''
+    substituteInPlace backend/dinit \
+      --replace-fail '/usr/bin/dinit-monitor' '${lib.getExe' dinit "dinit-monitor"}'
+  '';
+
+  mesonFlags = [
+    "-Dlocalstatedir=/var"
+    "-Dpam_moddir=${placeholder "out"}/lib/security"
+    (lib.mesonEnable "dinit" dinitSupport)
+    (lib.mesonEnable "runit" runitSupport)
+  ];
+
+  meta = {
+    homepage = "https://github.com/chimera-linux/turnstile";
+    description = "This program waits for user logins and then runs the associated user-service manager";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ vitrial ];
+    mainProgram = "turnstiled";
+  };
+
+})
