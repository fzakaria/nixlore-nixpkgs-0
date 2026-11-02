From: "Benno Lorenz" <bennolor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dex-oidc: 2.45.1 -> 2.46.1
Date: Mon, 02 Nov 2026 14:09:17 +0000
Message-ID: <582243.patch.b18a6073f3d1@nixpkgs.nixlore.dev>
In-Reply-To: <582243@nixpkgs.nixlore.dev>
References: <582243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582243/commits/b18a6073f3d13a0d6d86d5c4b83f45acea45afbe
X-GitHub-Login: bennolor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/dex-oidc.nix             |  7 +++++--
 pkgs/by-name/de/dex-oidc/package.nix | 10 +++++-----
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/dex-oidc.nix b/nixos/tests/dex-oidc.nix
index bc764cc1c471..fd540f5ccbf2 100644
--- a/nixos/tests/dex-oidc.nix
+++ b/nixos/tests/dex-oidc.nix
@@ -67,9 +67,12 @@
     with subtest("Login"):
         state = machine.succeed("curl -fs 'localhost:8080/dex/auth/mock?client_id=oidcclient&response_type=code&redirect_uri=https://example.com/callback&scope=openid' | sed -n 's/.*state=\\(.*\\)\">.*/\\1/p'").strip()
         print(f"Got state {state}")
-        # Login request returns 303 with redirect_url that has code as query parameter:
+        # Login request returns 303 with redirect_url that points back to the auth endpoint:
+        # http://localhost:8080/dex/auth?hmac=svcdQkHhAMIMyfVqiK3CamYG1pwu6AK1MUyu_9hfdyQ&req=vvnr3bdtb3xfr7urbvpqzwhoj
+        auth_url = machine.succeed(f"curl -fs 'localhost:8080/dex/auth/mock/login?back=&state={state}' -d 'login=admin&password=password' -w '%{{redirect_url}}'")
+        # Auth endpoint returns 303 with redirect_url that has code as query parameter:
         # https://example.com/callback?code=kibsamwdupuy2iwqnlbqei3u6&state=
-        code = machine.succeed(f"curl -fs 'localhost:8080/dex/auth/mock/login?back=&state={state}' -d 'login=admin&password=password' -w '%{{redirect_url}}' | sed -n 's/.*code=\\(.*\\)&.*/\\1/p'")
+        code = machine.succeed(f"curl -fs '{auth_url}' -o /dev/null -w '%{{redirect_url}}' | sed -n 's/.*code=\\(.*\\)&.*/\\1/p'")
         print(f"Got approval code {code}")
         bearer = machine.succeed(f"curl -fs localhost:8080/dex/token -u oidcclient:oidcclientsecret -d 'grant_type=authorization_code&redirect_uri=https://example.com/callback&code={code}' | jq .access_token -r").strip()
         print(f"Got access token {bearer}")
diff --git a/pkgs/by-name/de/dex-oidc/package.nix b/pkgs/by-name/de/dex-oidc/package.nix
index 4fa0922bcb4a..c7af81693937 100644
--- a/pkgs/by-name/de/dex-oidc/package.nix
+++ b/pkgs/by-name/de/dex-oidc/package.nix
@@ -1,24 +1,24 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nixosTests,
   testers,
   dex-oidc,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "dex";
-  version = "2.45.1";
+  version = "2.46.1";
 
   src = fetchFromGitHub {
     owner = "dexidp";
     repo = "dex";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-A6PHuo3cr9m7/u/o8agOL+BiKdOKuLDvlS62O7zt/Jk=";
+    sha256 = "sha256-1GlA38uxneuTvA0qbzHpZzavVKhyzSz1RqgymZ1SctQ=";
   };
 
-  vendorHash = "sha256-1D20aZhNUi7MUPfRTmSV4CZjLr0lUzbX4TI2LFcPY3U=";
+  vendorHash = "sha256-RHb1mNp096a8y8JQeOaJoS1e/XFcksxQDR3eqWLmpfg=";
 
   subPackages = [
     "cmd/dex"
