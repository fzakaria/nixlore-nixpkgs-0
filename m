From: "Pim Kunis" <pim@kunis.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin_exporter: init at 1.3.8
Date: Fri, 22 Aug 2025 06:29:40 +0000
Message-ID: <435791.patch.2d4839bf0d80@nixpkgs.nixlore.dev>
In-Reply-To: <435791@nixpkgs.nixlore.dev>
References: <435791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435791/commits/2d4839bf0d800cacfdd96c2023e2ca736599e876
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin_exporter/package.nix | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/je/jellyfin_exporter/package.nix

diff --git a/pkgs/by-name/je/jellyfin_exporter/package.nix b/pkgs/by-name/je/jellyfin_exporter/package.nix
new file mode 100644
index 000000000000..65ffd9c17b6b
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin_exporter/package.nix
@@ -0,0 +1,30 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "jellyfin_exporter";
+  version = "1.3.8";
+
+  src = fetchFromGitHub {
+    owner = "rebelcore";
+    repo = "jellyfin_exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7fIrjcy6y/Ayj43WeuPNCx3uVJyl5Wf6bWs5ta2PpWc=";
+  };
+
+  vendorHash = "sha256-JSOKDbefQyDLNy2y1oW7HUplQw8uhhOGZ+ueWyUYYQ0=";
+
+  preCheck = ''
+    GOPATH=$out
+  '';
+
+  meta = {
+    description = "Jellyfin Media System metrics exporter for prometheus";
+    homepage = "https://github.com/rebelcore/jellyfin_exporter";
+    license = lib.licenses.asl20;
+    mainProgram = "jellyfin_exporter";
+    maintainers = with lib.maintainers; [ pizzapim ];
+  };
+})
