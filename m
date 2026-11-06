From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterbridge-org: init at 1.26.1-unstable-2026-10-24
Date: Fri, 06 Nov 2026 19:15:43 +0000
Message-ID: <584132.patch.2c2b48f8e0b8@nixpkgs.nixlore.dev>
In-Reply-To: <584132@nixpkgs.nixlore.dev>
References: <584132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584132/commits/2c2b48f8e0b88a9704c73c54997448a5138b9b9c
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matterbridge-org/package.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ma/matterbridge-org/package.nix

diff --git a/pkgs/by-name/ma/matterbridge-org/package.nix b/pkgs/by-name/ma/matterbridge-org/package.nix
new file mode 100644
index 000000000000..25ad91902012
--- /dev/null
+++ b/pkgs/by-name/ma/matterbridge-org/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "matterbridge-org";
+  version = "1.26.1-unstable-2026-10-24";
+
+  src = fetchFromGitHub {
+    owner = "matterbridge-org";
+    repo = "matterbridge";
+    rev = "ef72d19f9d88e00032dfa8062d7920a67466491f";
+    hash = "sha256-GjXoRgQt0AOeVVazAPT4APqfLmgr6vtmdWEJ+OUL5Ls=";
+  };
+
+  vendorHash = "sha256-8p3r3PfqdY2y/FPgmq6SCG1wZhgZ3soCfjKRyvXdGq0=";
+
+  __structuredAttrs = true;
+
+  subPackages = [ "." ];
+
+  tags = [ "goolm" ];
+
+  meta = {
+    description = "matterbridge community-maintained fork";
+    homepage = "https://github.com/matterbridge-org/matterbridge";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ tobiasBora ];
+    mainProgram = "matterbridge";
+  };
+}
