From: "gwg313" <gwg313@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toofan: init at 2.2.0
Date: Sat, 02 May 2026 17:19:22 +0000
Message-ID: <515912.patch.3cbc8c646fc6@nixpkgs.nixlore.dev>
In-Reply-To: <515912@nixpkgs.nixlore.dev>
References: <515912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515912/commits/3cbc8c646fc63153ff5131c8c0055bd195318a34
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: gwg313 <gwg313@pm.me>
---
 pkgs/by-name/to/toofan/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/to/toofan/package.nix

diff --git a/pkgs/by-name/to/toofan/package.nix b/pkgs/by-name/to/toofan/package.nix
new file mode 100644
index 000000000000..880b727831a9
--- /dev/null
+++ b/pkgs/by-name/to/toofan/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "toofan";
+  version = "2.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vyrx-dev";
+    repo = "toofan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pm3q6Fb/lUl49PsxQd7+0R9iFNQbDH05fn7O4pYAWi0=";
+  };
+
+  vendorHash = "sha256-YSjJ8NOL97hXZLnfGYIjoKmARv+gWOsv+5qkl9konnA=";
+
+  ldflags = [ "-s" ];
+
+  meta = {
+    description = "A minimal, lightning-fast typing TUI for your terminal";
+    homepage = "https://github.com/vyrx-dev/toofan";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gwg313 ];
+    mainProgram = "toofan";
+  };
+})
