From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima: add meta.knownVulnerabilities
Date: Thu, 06 Nov 2025 18:35:01 +0000
Message-ID: <459225.patch.2ddbda94672d@nixpkgs.nixlore.dev>
In-Reply-To: <459225@nixpkgs.nixlore.dev>
References: <459225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459225/commits/2ddbda94672df83e443315e14767b3f159a7f1e3
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version 1.0.7 (in release-25.05) is related to these CVEs.

refs:
  * 1.0.7 -> 1.1.1: 97c0a198aa6e52b365281d59b6ae633d744e88cf
  * 1.2.1 -> 1.2.2: d0beb16463f732236e1ba31e134e8c20e7aac25c

Not-cherry-picked-because: Updating to 1.2.2 is not suitable for stable channels. This is because version 1.1.1 is not compatible, especially on the package manager side.
---
 pkgs/applications/virtualization/lima/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
index 8df5bc671830..e779b3b7345a 100644
--- a/pkgs/applications/virtualization/lima/default.nix
+++ b/pkgs/applications/virtualization/lima/default.nix
@@ -91,5 +91,13 @@ buildGoModule rec {
     changelog = "https://github.com/lima-vm/lima/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ anhduy ];
+    knownVulnerabilities = [
+      "There are some CVEs in the nerdctl dependency. Has been fixed in Nixpkgs unstable."
+      "CVE-2024-25621"
+      "CVE-2025-64329"
+      "CVE-2025-31133"
+      "CVE-2025-52565"
+      "CVE-2025-52881"
+    ];
   };
 }
