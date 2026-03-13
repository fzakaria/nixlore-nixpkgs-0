From: "Logan Barnett" <logustus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-pagerduty: init at 1.8.0
Date: Fri, 13 Mar 2026 20:13:44 +0000
Message-ID: <499662.patch.175824462767@nixpkgs.nixlore.dev>
In-Reply-To: <499662@nixpkgs.nixlore.dev>
References: <499662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499662/commits/1758244627677bf560b4cb6a10b185dd8f951dd1
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLI and Go client library for the PagerDuty v2 API.
Provides the `pd` command with full schedule override support.

Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/go/go-pagerduty/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/go/go-pagerduty/package.nix

diff --git a/pkgs/by-name/go/go-pagerduty/package.nix b/pkgs/by-name/go/go-pagerduty/package.nix
new file mode 100644
index 000000000000..fd855cc7aa19
--- /dev/null
+++ b/pkgs/by-name/go/go-pagerduty/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-pagerduty";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "PagerDuty";
+    repo = "go-pagerduty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7RBBbe30RQ74DUK/YhBOMyyF5TFfY4WifkPVU070CGU=";
+  };
+
+  vendorHash = "sha256-sTCnJfnW/tIn6XlgCfFXRDHv380TDGwGVoB19ADL1WU=";
+
+  subPackages = [ "command" ];
+
+  postInstall = ''
+    mv $out/bin/command $out/bin/pd
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI and Go client library for the PagerDuty v2 API";
+    homepage = "https://github.com/PagerDuty/go-pagerduty";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ logan-barnett ];
+    mainProgram = "pd";
+  };
+})
