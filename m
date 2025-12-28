From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varunastra: init at 1.1
Date: Sun, 28 Dec 2025 11:28:00 +0000
Message-ID: <474779.patch.66e60c84853d@nixpkgs.nixlore.dev>
In-Reply-To: <474779@nixpkgs.nixlore.dev>
References: <474779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474779/commits/66e60c84853d65a94993263785d3914945111a24
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to enhance the security of Docker environments

https://github.com/redhuntlabs/Varunastra
---
 pkgs/by-name/va/varunastra/package.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/va/varunastra/package.nix

diff --git a/pkgs/by-name/va/varunastra/package.nix b/pkgs/by-name/va/varunastra/package.nix
new file mode 100644
index 000000000000..7b2d9f1046e6
--- /dev/null
+++ b/pkgs/by-name/va/varunastra/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "varunastra";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "redhuntlabs";
+    repo = "Varunastra";
+    tag = "v${version}";
+    hash = "sha256-nyvTbfKEwUwHwuKSRaABigM6eG6LFGd9HwGpATUg/5E=";
+  };
+
+  vendorHash = "sha256-gt33THFCJWTqnhX1+O0WZJH2sbskM/NEZru7QUDFgQs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Tool to enhance the security of Docker environments";
+    homepage = "https://github.com/redhuntlabs/Varunastra";
+    changelog = "https://github.com/redhuntlabs/Varunastra/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "varunastra";
+  };
+}
