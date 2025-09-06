From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dli: init at 0-unstable-2025-09-06
Date: Sat, 06 Sep 2025 12:00:17 +0000
Message-ID: <440652.patch.a784a11d3ab7@nixpkgs.nixlore.dev>
In-Reply-To: <440652@nixpkgs.nixlore.dev>
References: <440652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440652/commits/a784a11d3ab7c29473592e5968316c11e3ebd485
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dli/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/dl/dli/package.nix

diff --git a/pkgs/by-name/dl/dli/package.nix b/pkgs/by-name/dl/dli/package.nix
new file mode 100644
index 000000000000..6c50c0c116eb
--- /dev/null
+++ b/pkgs/by-name/dl/dli/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "dli";
+  version = "0-unstable-2025-09-06";
+
+  src = fetchFromGitHub {
+    owner = "haylinmoore";
+    repo = "dli";
+    rev = "176302f80cf771a7a15d9df58c3296a979f18e28";
+    hash = "sha256-I8ozN5ucBhsArehSQibTLlYavq+4rBRUvU42Cli4KVo=";
+  };
+
+  vendorHash = "sha256-kgf/tt1Mr/3ja3or0zL/Mqnwy00XiGj7rdM/MnhjWZw=";
+
+  meta = {
+    description = "CLI based tool for managing DNS records";
+    homepage = "https://github.com/haylinmoore/dli";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.haylin ];
+    mainProgram = "dli";
+  };
+}
