From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.volkswagencarnet: fix requirements and version in manifest.json
Date: Tue, 02 Dec 2025 16:57:03 +0000
Message-ID: <467202.patch.335e9594d887@nixpkgs.nixlore.dev>
In-Reply-To: <467202@nixpkgs.nixlore.dev>
References: <467202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467202/commits/335e9594d88710b4ba043e0be0504843696af7a8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/volkswagencarnet/package.nix            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
index 368c91c3a0c5..d0f834721577 100644
--- a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
@@ -19,6 +19,10 @@ buildHomeAssistantComponent rec {
     hash = "sha256-qXtZwiQRPNtxAsdp2gOoToqT4CHXS+76EWrzqp+9udk=";
   };
 
+  postPatch = ''
+    python3 manage/update_manifest.py --version '${version}'
+  '';
+
   dependencies = [ volkswagencarnet ];
 
   nativeCheckInputs = [
