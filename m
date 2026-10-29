From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config: handle removal problems as errors when config.allowAliases
Date: Thu, 29 Oct 2026 18:35:35 +0000
Message-ID: <580633.patch.4d6c88f52374@nixpkgs.nixlore.dev>
In-Reply-To: <580633@nixpkgs.nixlore.dev>
References: <580633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580633/commits/4d6c88f5237421f915769d144c28415c99dae1d6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4fc6dea92528..755d0f4e408b 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -559,6 +559,11 @@ in
         kind = "removal";
         handler = "warn";
       }
+      # Throw upon package removal to please CI evaluation.
+      (lib.mkIf config.allowAliases {
+        kind = "removal";
+        handler = "error";
+      })
       (lib.mkIf (lib.elem "maintainerless" config.showDerivationWarnings) {
         kind = "maintainerless";
         handler = "warn";
