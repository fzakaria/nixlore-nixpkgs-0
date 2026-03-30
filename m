From: "Mikalai Seva" <mikalai.seva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_plugin_file: init at 0.22.0
Date: Mon, 30 Mar 2026 10:19:22 +0000
Message-ID: <504951.patch.f5d7842b815c@nixpkgs.nixlore.dev>
In-Reply-To: <504951@nixpkgs.nixlore.dev>
References: <504951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504951/commits/f5d7842b815ce04ffea77889040034d0e8bb9985
X-GitHub-Login: asakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nu/nushell-plugin-file/package.nix        | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell-plugin-file/package.nix

diff --git a/pkgs/by-name/nu/nushell-plugin-file/package.nix b/pkgs/by-name/nu/nushell-plugin-file/package.nix
new file mode 100644
index 000000000000..6900feeb6500
--- /dev/null
+++ b/pkgs/by-name/nu/nushell-plugin-file/package.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_file";
+  version = "0.22.0";
+
+  src = fetchFromGitHub {
+    owner = "fdncred";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    sha256 = "1bqli50sx7ldi1wvf6i622xq98y3h86lv989dsw8qvl0abbb4mm6";
+  };
+
+  cargoHash = "sha256-lGxwrkjQPK054cmMs0livc8g3MBlQex+m1XUBlDxjWs=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  meta = {
+    description = "A file system plugin for Nushell";
+    mainProgram = "nu_plugin_file";
+    homepage = "https://github.com/fdncred/nu_plugin_file";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ asakura ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 305ece210f28..a14b3e171301 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8748,6 +8748,7 @@ with pkgs;
     desktop_notifications =
       callPackage ../by-name/nu/nushell-plugin-desktop_notifications/package.nix
         { };
+    file = callPackage ../by-name/nu/nushell-plugin-file/package.nix { };
   };
 
   net-tools =
