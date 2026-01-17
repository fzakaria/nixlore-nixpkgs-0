From: "snowflake-hd" <david.patrick.gonska@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-style-search: init at 1.1.2
Date: Sat, 17 Jan 2026 15:51:42 +0000
Message-ID: <481063.patch.78dfbeb72251@nixpkgs.nixlore.dev>
In-Reply-To: <481063@nixpkgs.nixlore.dev>
References: <481063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481063/commits/78dfbeb722518f4c959f122a5e66e87beb18a2cb
X-GitHub-Login: snowflake-hd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-style-search/package.nix | 32 ++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-style-search/package.nix

diff --git a/pkgs/by-name/ni/nix-style-search/package.nix b/pkgs/by-name/ni/nix-style-search/package.nix
new file mode 100644
index 000000000000..615386b3978a
--- /dev/null
+++ b/pkgs/by-name/ni/nix-style-search/package.nix
@@ -0,0 +1,32 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule rec {
+  pname = "nix-style-search";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "snowflake-hd";
+    repo = "nix-style-search";
+    rev = "v${version}";
+    hash = "sha256-GY1u1hdTQHiKdlbiW8OG2/Ks6Gw1DUy9jkDXmkqcPns=";
+  };
+
+  vendorHash = "sha256-NICwZgVyJ9q9Eg0b7vU0QJSkyAaK+BW0fPFGZXtDkbk=";
+
+  subPackages = [ "cmd/nix-style-search" ];
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "TUI for searching nixpkgs with style";
+    mainProgram = "nix-style-search";
+    homepage = "https://github.com/snowflake-hd/nix-style-search";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ snowflake-hd ];
+  };
+}
