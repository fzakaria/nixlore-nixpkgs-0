From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rido: init at 0.6.0
Date: Wed, 17 Sep 2025 23:46:13 +0000
Message-ID: <443904.patch.a4fb4d0ae9f8@nixpkgs.nixlore.dev>
In-Reply-To: <443904@nixpkgs.nixlore.dev>
References: <443904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443904/commits/a4fb4d0ae9f8a8bbbdd58bcdc89706f7abe610ac
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rido/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ri/rido/package.nix

diff --git a/pkgs/by-name/ri/rido/package.nix b/pkgs/by-name/ri/rido/package.nix
new file mode 100644
index 000000000000..73a7ba1bab0b
--- /dev/null
+++ b/pkgs/by-name/ri/rido/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage {
+  pname = "rido";
+  version = "0.6.0-unstable-2025-09-13";
+
+  src = fetchFromGitHub {
+    owner = "lj3954";
+    repo = "rido";
+    rev = "a1aa36a6108b34d2495256868b3b720170b8c306";
+    hash = "sha256-welK63Bbckr6/OrA2BQmuVPfYVhkOgBttDnC7BlzP4U=";
+  };
+
+  cargoHash = "sha256-yKr6HW0PaNx1ha6yCuimebEf8oG9K0ug8lX5Gq+Cx9o=";
+
+  meta = {
+    description = "Fetch valid URLs and checksums of Microsoft Operating Systems";
+    homepage = "https://github.com/lj3954/rido";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "rido";
+    maintainers = with lib.maintainers; [ stv0g ];
+  };
+}
