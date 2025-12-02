From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] home-assistant-custom-components.rct_power: set ignoreVersionRequirement
Date: Tue, 02 Dec 2025 16:59:50 +0000
Message-ID: <467204.patch.4c8110ce98fe@nixpkgs.nixlore.dev>
In-Reply-To: <467204@nixpkgs.nixlore.dev>
References: <467204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467204/commits/4c8110ce98feb299c5b1dbae27b152fd79c4a1e5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/rct_power/package.nix   | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/rct_power/package.nix b/pkgs/servers/home-assistant/custom-components/rct_power/package.nix
index 3096d8ba67cf..d22d017e53c2 100644
--- a/pkgs/servers/home-assistant/custom-components/rct_power/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/rct_power/package.nix
@@ -21,6 +21,11 @@ buildHomeAssistantComponent rec {
     rctclient
   ];
 
+  ignoreVersionRequirement = [
+    # rctclient 0.0.4 was never published on PyPI
+    "rctclient"
+  ];
+
   doCheck = false; # no tests
 
   meta = with lib; {
