From: "tximi" <Tximista64@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yargen-go: init at 0.1.0
Date: Sat, 15 Aug 2026 21:45:57 +0000
Message-ID: <553129.patch.d4680fc13379@nixpkgs.nixlore.dev>
In-Reply-To: <553129@nixpkgs.nixlore.dev>
References: <553129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553129/commits/d4680fc133790f363e5ef621f3bc43c416168651
X-GitHub-Login: tximista64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yargen-go/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ya/yargen-go/package.nix

diff --git a/pkgs/by-name/ya/yargen-go/package.nix b/pkgs/by-name/ya/yargen-go/package.nix
new file mode 100644
index 000000000000..c3865143d702
--- /dev/null
+++ b/pkgs/by-name/ya/yargen-go/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "yargen-go";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Neo23x0";
+    repo = "yarGen-Go";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XQNEyjiv2v5coBksHqrTG1rkdtjaUEGsHLr8REEKx3Y=";
+  };
+
+  vendorHash = "sha256-FltSHAvR1IJL5UlXf+Cxpmhdr35JTrPhB2flh0bbZAY=";
+
+  subPackages = [
+    "cmd/yargen"
+    "cmd/yargen-util"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Automatic YARA rule generator (Go rewrite of yarGen)";
+    longDescription = ''
+      yarGen-Go generates YARA rules from strings found in malware
+      samples while filtering out strings that also occur in goodware.
+      It is a Go rewrite of the original Python yarGen by Florian Roth,
+      and ships two binaries: yargen (CLI + web UI rule generator) and
+      yargen-util (goodware database management).
+    '';
+    homepage = "https://github.com/Neo23x0/yarGen-Go";
+    changelog = "https://github.com/Neo23x0/yarGen-Go/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.tximista64 ];
+    mainProgram = "yargen";
+  };
+})
