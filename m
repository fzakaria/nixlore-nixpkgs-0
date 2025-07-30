From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamworks: init at 0.97.2
Date: Wed, 30 Jul 2025 22:01:32 +0000
Message-ID: <429690.patch.ac307e9768f3@nixpkgs.nixlore.dev>
In-Reply-To: <429690@nixpkgs.nixlore.dev>
References: <429690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429690/commits/ac307e9768f339eda9ef0f57bcc1289b0ea1af9e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NGI project.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/steamworks/package.nix | 65 ++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/st/steamworks/package.nix

diff --git a/pkgs/by-name/st/steamworks/package.nix b/pkgs/by-name/st/steamworks/package.nix
new file mode 100644
index 000000000000..c528c6897c95
--- /dev/null
+++ b/pkgs/by-name/st/steamworks/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  bison,
+  cmake,
+  flex,
+  arpa2cm,
+  arpa2common,
+  catch2,
+  log4cpp,
+  openldap,
+  sqlite,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "steamworks";
+  version = "0.97.2";
+
+  src = fetchFromGitLab {
+    owner = "arpa2";
+    repo = "steamworks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hD1nTyv/t7MQdopqivfSE0o4Qk1ymG8zQVg56lY+t9o=";
+  };
+
+  # src/common/logger.h:254:63: error: 'uint8_t' does not name a type
+  postPatch = ''
+    sed -i "38i #include <cstdint>" src/common/logger.h
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    flex
+  ];
+
+  buildInputs = [
+    arpa2cm
+    arpa2common
+    flex
+    log4cpp
+    openldap
+    sqlite
+  ];
+
+  # Currently doesn't build in `Release` since a macro is messing with some code
+  # when building in `Release`.
+  cmakeBuildType = "Debug";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Configuration information distributed over LDAP in near realtime";
+    homepage = "https://gitlab.com/arpa2/steamworks";
+    changelog = "https://gitlab.com/arpa2/steamworks/-/blob/v${finalAttrs.version}/CHANGES";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+    teams = [ lib.teams.ngi ];
+    platforms = lib.platforms.linux;
+  };
+})
