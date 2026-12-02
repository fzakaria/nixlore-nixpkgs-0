From: "Rick Sanchez" <Rick.Sanchez@Wabalaba.dubdub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurral: 3.1.0 -> 3.2.0
Date: Wed, 02 Dec 2026 00:18:51 +0000
Message-ID: <596351.patch.3bec885d543a@nixpkgs.nixlore.dev>
In-Reply-To: <596351@nixpkgs.nixlore.dev>
References: <596351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596351/commits/3bec885d543a4f70a217309129a9b1b3b7b935d7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit 241253f38e5b9dcaeb5dcf942458cc31ad4b7020)
---
 nixos/modules/services/misc/aurral.nix |  1 +
 nixos/tests/aurral.nix                 | 13 +++++++++----
 pkgs/by-name/au/aurral/package.nix     |  8 ++++----
 3 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
index 49c08bc2536d..057564746aa8 100644
--- a/nixos/modules/services/misc/aurral.nix
+++ b/nixos/modules/services/misc/aurral.nix
@@ -159,6 +159,7 @@ in
           "AF_UNIX"
           "AF_INET"
           "AF_INET6"
+          "AF_NETLINK"
         ];
         # cloudflared's QUIC transport requires binding dynamically allocated UDP ports.
         SystemCallErrorNumber = "EPERM";
diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
index 80de301ccc41..4a3019fe73ee 100644
--- a/nixos/tests/aurral.nix
+++ b/nixos/tests/aurral.nix
@@ -30,11 +30,16 @@
 
     machine.succeed('curl --fail http://localhost:3001/api/health')
 
+    api = "http://localhost:3001/api"
+    credentials = json.dumps({"authUser": "admin", "authPassword": "test-password"})
+    account = machine.succeed(f"curl -fsS --json {shlex.quote(credentials)} {api}/onboarding/complete")
+    auth = f"Authorization: Bearer {json.loads(account)['token']}"
+
+    with subtest("Connect advertises a LAN address"):
+        status = machine.succeed(f"curl -fsS -H '{auth}' {api}/connect")
+        assert json.loads(status)["lanHints"], status
+
     with subtest("Packaged and user-installed plugins coexist"):
-        api = "http://localhost:3001/api"
-        credentials = json.dumps({"authUser": "admin", "authPassword": "test-password"})
-        account = machine.succeed(f"curl -fsS --json {shlex.quote(credentials)} {api}/onboarding/complete")
-        auth = f"Authorization: Bearer {json.loads(account)['token']}"
         machine.succeed(
             "runuser -u aurral -- cp -r --no-preserve=mode "
             "${pkgs.aurralPlugins.setlists} /var/lib/aurral/plugins/setlists"
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index 1a57cd736065..e152fbbf65e3 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -28,12 +28,12 @@ let
   # Upstream pins a Node minor release, but Nixpkgs tracks the latest Node 26.
   relaxNodeVersion = ''
     substituteInPlace package.json \
-      --replace-fail '"node": "26.12.x"' '"node": "26.x"'
+      --replace-fail '"node": "26.13.x"' '"node": "26.x"'
   '';
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aurral";
-  version = "3.1.0";
+  version = "3.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lklynet";
     repo = "aurral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rORCv0O9OvgfIC4qQeNZMaISu3ciiwecWNTYIQ0NFas=";
+    hash = "sha256-F8Ua3NhkTB/4wkDq56R9nvGYRG4nKlldDfor9Gxf43w=";
   };
 
   postPatch = relaxNodeVersion;
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     postPatch = relaxNodeVersion;
     fetcherVersion = 5;
-    hash = "sha256-o9BTUedHn9nuUPWaXTKSKa/pvEB7Pq2Fw8ehgi6h0RU=";
+    hash = "sha256-4x70UJyASgVsSnN354ACRIuNCh2+4yyU8HqJ22YDI7w=";
   };
 
   nativeBuildInputs = [
