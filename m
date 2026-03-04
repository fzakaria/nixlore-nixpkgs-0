From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: init at 1.0.0
Date: Wed, 04 Mar 2026 08:22:50 +0000
Message-ID: <496513.patch.643ec44ee8d1@nixpkgs.nixlore.dev>
In-Reply-To: <496513@nixpkgs.nixlore.dev>
References: <496513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496513/commits/643ec44ee8d16da813937b61b43f30de26a5a149
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fingerprinting CLI tool for various protocols

https://github.com/praetorian-inc/nerva
---
 pkgs/by-name/ne/nerva/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ne/nerva/package.nix

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
new file mode 100644
index 000000000000..55173202f9cb
--- /dev/null
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nerva";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "praetorian-inc";
+    repo = "nerva";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EZQQLXN9eixL3BUSn6VAaKPe9uA3uW1l6zfzq3bG+vk=";
+  };
+
+  vendorHash = "sha256-h3pxl84P7dUmXJJ9t/Rnzx0oJcGnA+7ytGWhk401ecY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  # Tests require a docker setup
+  doCheck = false;
+
+  meta = {
+    description = "Fingerprinting CLI tool for various protocols";
+    homepage = "https://github.com/praetorian-inc/nerva";
+    changelog = "https://github.com/praetorian-inc/nerva/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "nerva";
+  };
+})
