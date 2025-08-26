From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/tests/gotenberg: auto start chromium and libreoffice to detect failures starting them without having to convert a document
Date: Tue, 26 Aug 2025 15:15:09 +0000
Message-ID: <437143.patch.88b387f90d45@nixpkgs.nixlore.dev>
In-Reply-To: <437143@nixpkgs.nixlore.dev>
References: <437143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437143/commits/88b387f90d45f8e5a51a078ae12731c3d5424c9d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gotenberg.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/gotenberg.nix b/nixos/tests/gotenberg.nix
index c640657ea872..05b326996aa6 100644
--- a/nixos/tests/gotenberg.nix
+++ b/nixos/tests/gotenberg.nix
@@ -7,6 +7,9 @@
   nodes.machine = {
     services.gotenberg = {
       enable = true;
+      # fail the service if any of those does not come up
+      chromium.autoStart = true;
+      libreoffice.autoStart = true;
     };
   };
 
