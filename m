From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpoller: add support for api key
Date: Sun, 18 Jan 2026 21:11:58 +0000
Message-ID: <481430.patch.35fff38142a5@nixpkgs.nixlore.dev>
In-Reply-To: <481430@nixpkgs.nixlore.dev>
References: <481430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481430/commits/35fff38142a5a471f6137d42479703fe18e6f8f0
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/unpoller.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/monitoring/unpoller.nix b/nixos/modules/services/monitoring/unpoller.nix
index 514afb2fe8b2..9553a62c0d72 100644
--- a/nixos/modules/services/monitoring/unpoller.nix
+++ b/nixos/modules/services/monitoring/unpoller.nix
@@ -208,6 +208,16 @@ in
             '';
             apply = v: "file://${v}";
           };
+          api_key = lib.mkOption {
+            type = lib.types.path;
+            default = pkgs.writeText "unpoller-unifi-default.api_key" "unifi";
+            defaultText = lib.literalExpression "unpoller-unifi-default.api_key";
+            description = ''
+              Path of a file containing the API Key for authentication.
+              This file needs to be readable by the unifi-poller user.
+            '';
+            apply = v: "file://${v}";
+          };
           url = lib.mkOption {
             type = lib.types.str;
             default = "https://unifi:8443";
