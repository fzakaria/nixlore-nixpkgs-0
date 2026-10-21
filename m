From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.headplane: fix eval
Date: Wed, 21 Oct 2026 11:43:26 +0000
Message-ID: <576798.patch.9dacb4018d0a@nixpkgs.nixlore.dev>
In-Reply-To: <576798@nixpkgs.nixlore.dev>
References: <576798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576798/commits/9dacb4018d0a7bb1ffd9681352523df5a6655586
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/headplane.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/headplane.nix b/nixos/tests/headplane.nix
index 331012b12fdd..d0dca660a4e8 100644
--- a/nixos/tests/headplane.nix
+++ b/nixos/tests/headplane.nix
@@ -34,15 +34,14 @@ in
         cookie_max_age = 3600;
         cookie_domain = "127.0.0.1";
       };
+      settings.headscale = {
+        api_key_path = headscaleApiKey;
+      };
       settings.oidc = {
         enabled = false;
         issuer = "https://provider.example.com/issuer-url";
         client_id = "your-client-id";
         client_secret_path = oidcClientSecret;
-        headscale_api_key_path = headscaleApiKey;
-        redirect_uri = "http://127.0.0.1:3000/admin/oidc/callback";
-        strict_validation = true;
-        user_storage_file = "/var/lib/headplane/users.json";
       };
     };
   };
