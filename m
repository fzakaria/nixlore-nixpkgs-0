From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydrasect: init at 2025-08-27
Date: Tue, 19 Aug 2025 20:27:25 +0000
Message-ID: <435093.patch.6497c8c0a09a@nixpkgs.nixlore.dev>
In-Reply-To: <435093@nixpkgs.nixlore.dev>
References: <435093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435093/commits/6497c8c0a09a9261a6b29a19a3390d1fb1c18b61
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/by-name/hy/hydrasect/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/hy/hydrasect/package.nix

diff --git a/pkgs/by-name/hy/hydrasect/package.nix b/pkgs/by-name/hy/hydrasect/package.nix
new file mode 100644
index 000000000000..b3d5840b5bbe
--- /dev/null
+++ b/pkgs/by-name/hy/hydrasect/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "hydrasect";
+  version = "0.1.0-unstable-2025-08-27";
+
+  src = fetchFromGitHub {
+    owner = "blitz";
+    repo = "hydrasect";
+    rev = "88161c6d8dce16bf832599cf8ab544bbe5857c00";
+    hash = "sha256-Na7MlT+OXHZBtCKqJ0IzK4k3XfvQhsY+lnUJFG66YDU=";
+  };
+
+  cargoHash = "sha256-muqG74Ze6aUURPutuKlXvq5ayglJ7TGAzeji89lsoLk=";
+
+  meta = {
+    description = "Tool that makes bisecting nixpkgs pleasant";
+    homepage = "https://github.com/blitz/hydrasect";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ kiara ];
+    mainProgram = "hydrasect";
+  };
+}
