From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [25.05] consul: mark vulnerable
Date: Sun, 05 Oct 2025 04:33:23 +0000
Message-ID: <448731.patch.b9b552346e87@nixpkgs.nixlore.dev>
In-Reply-To: <448731@nixpkgs.nixlore.dev>
References: <448731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448731/commits/b9b552346e873642814d30ea8f55401753d61352
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update would need Go 1.25.

Not-cherry-picked-because: Was updated on master.
---
 pkgs/by-name/co/consul/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 0f6d71d1005d..1057f535682d 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -64,5 +64,14 @@ buildGoModule rec {
       techknowlogick
     ];
     mainProgram = "consul";
+    knownVulnerabilities = [
+      (lib.concatStringsSep " " [
+        "Note: These issues are fixed in the unstable nixpkgs releases."
+        "They cannot be fixed in the 25.05 release due to incompatible Go versions."
+      ])
+      "Remote authentication bypass (https://github.com/hashicorp/consul/pull/22612)"
+      "Local attacker can see TLS private key in some cases (https://github.com/hashicorp/consul/pull/22626)"
+      "Comparisons of sensitive values may be susceptible to timing attacks (https://github.com/hashicorp/consul/pull/22537)"
+    ];
   };
 }
