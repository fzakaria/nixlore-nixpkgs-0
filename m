From: "tsandrini" <t@tsandrini.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbmd: init at 0.13-unstable-2025-08-08
Date: Thu, 02 Oct 2025 07:43:56 +0000
Message-ID: <447938.patch.35e9a405b185@nixpkgs.nixlore.dev>
In-Reply-To: <447938@nixpkgs.nixlore.dev>
References: <447938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447938/commits/35e9a405b18599d6601c60293a6f1053dcfca974
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mbmd: append missing release tag
---
 pkgs/by-name/mb/mbmd/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/mb/mbmd/package.nix

diff --git a/pkgs/by-name/mb/mbmd/package.nix b/pkgs/by-name/mb/mbmd/package.nix
new file mode 100644
index 000000000000..94a97a998ba7
--- /dev/null
+++ b/pkgs/by-name/mb/mbmd/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+let
+  version = "0.13-unstable-2025-08-08";
+  rev = "499ae856f44e511b236660d9dce0021f758fc64e";
+  modulePath = "github.com/volkszaehler/mbmd";
+in
+buildGoModule {
+  pname = "mbmd";
+  inherit version;
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "volkszaehler";
+    repo = "mbmd";
+    hash = "sha256-HdldLF9+QgaIvGG8lAENvUiPonMwrdHUphGRSmaeRj8=";
+  };
+
+  tags = [ "release" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X ${modulePath}/server.Version=${version}"
+    "-X ${modulePath}/server.Commit=${rev}"
+  ];
+
+  vendorHash = "sha256-L816AQmyL6ZctKgImbU/cAYSQkQhxuhvtr4SyjPKMFs=";
+
+  env.CGO_ENABLED = 0; # NOTE: Pure Go
+
+  meta = with lib; {
+    description = "ModBus Measurement Daemon - simple reading of data from ModBus meters and grid inverters";
+    homepage = "https://github.com/volkszaehler/mbmd";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ tsandrini ];
+    mainProgram = "mbmd";
+  };
+}
