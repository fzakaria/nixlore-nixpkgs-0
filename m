From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netatalk-client: init at 1.0.0
Date: Wed, 22 Jul 2026 14:53:24 +0000
Message-ID: <544588.patch.b6d918b4647a@nixpkgs.nixlore.dev>
In-Reply-To: <544588@nixpkgs.nixlore.dev>
References: <544588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544588/commits/b6d918b4647a48ca5843845aae08401c4703ce10
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netatalk-client/package.nix | 70 +++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ne/netatalk-client/package.nix

diff --git a/pkgs/by-name/ne/netatalk-client/package.nix b/pkgs/by-name/ne/netatalk-client/package.nix
new file mode 100644
index 000000000000..521e785c2711
--- /dev/null
+++ b/pkgs/by-name/ne/netatalk-client/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nixosTests,
+  meson,
+  ninja,
+  pkg-config,
+  libgcrypt,
+  readline,
+  libbsd,
+  fuse3,
+  avahi,
+  # Build the FUSE filesystem client (afpfsd / mount_afpfs).
+  withFuse ? stdenv.hostPlatform.isLinux,
+  # Zeroconf service discovery for `afpc discover` and `afpcmd --browse`.
+  withZeroconf ? stdenv.hostPlatform.isLinux,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netatalk-client";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Netatalk";
+    repo = "netatalk-client";
+    tag = finalAttrs.version;
+    hash = "sha256-8e2HQwBdAWqSMZxnA6kgFQmBAkI5NyWoWlolb9SzbCM=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgcrypt
+    readline
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux libbsd
+  ++ lib.optional withFuse fuse3
+  ++ lib.optional withZeroconf avahi;
+
+  mesonFlags = [
+    (lib.mesonBool "enable-fuse" withFuse)
+    # Zeroconf detection is "auto" and silently falls back to a stub backend,
+    # so pin it rather than letting it depend on what leaks into the sandbox.
+    (lib.mesonEnable "zeroconf" withZeroconf)
+  ]
+  ++ lib.optional withZeroconf (lib.mesonOption "zeroconf-backend" "avahi");
+
+  passthru.tests = {
+    inherit (nixosTests) netatalk;
+  };
+
+  meta = {
+    description = "AFP (Apple Filing Protocol) client: afpcmd shell and FUSE filesystem";
+    homepage = "https://github.com/Netatalk/netatalk-client";
+    changelog = "https://github.com/Netatalk/netatalk-client/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "afpcmd";
+    maintainers = with lib.maintainers; [ nulleric ];
+    platforms = lib.platforms.unix;
+  };
+})
