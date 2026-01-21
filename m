From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system-manager: init at 1.0.0
Date: Wed, 21 Jan 2026 18:28:45 +0000
Message-ID: <482378.patch.2d8e5426896e@nixpkgs.nixlore.dev>
In-Reply-To: <482378@nixpkgs.nixlore.dev>
References: <482378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482378/commits/2d8e5426896e2845afae3d155d2b5f98997443f8
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-manager/package.nix | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/sy/system-manager/package.nix

diff --git a/pkgs/by-name/sy/system-manager/package.nix b/pkgs/by-name/sy/system-manager/package.nix
new file mode 100644
index 000000000000..c8570f7b6f13
--- /dev/null
+++ b/pkgs/by-name/sy/system-manager/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  dbus,
+  pkg-config,
+  clippy,
+  nix,
+  cargo,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "system-manager";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "numtide";
+    repo = "system-manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Jjvn9gPmL6otZcaYjzE4cXLQFyzAEEsnpgwP3OoN8Gk=";
+  };
+
+  cargoHash = "sha256-A3A1RRx9U43u6wmzPE+yZwi08m7vcD5ccLC89TgDvOg=";
+
+  buildInputs = [ dbus ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  nativeCheckInputs = [
+    clippy
+    nix
+    cargo
+  ];
+
+  preCheck = ''
+    cargo clippy
+
+    # Stop the Nix command from trying to create /nix/var/nix/profiles.
+    #
+    # https://nix.dev/manual/nix/2.24/command-ref/new-cli/nix3-profile#profiles
+    export NIX_STATE_DIR=$TMPDIR
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage system config using nix on any distro";
+    homepage = "http://system-manager.net";
+    license = lib.licenses.mit;
+    mainProgram = "system-manager";
+    maintainers = with lib.maintainers; [ jfroche ];
+    platforms = lib.platforms.unix;
+  };
+})
