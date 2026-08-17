From: =?utf-8?q?Richard_St=C3=B6ckl?= <richard.stoeckl@ait.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/acme: fix missing Restart= to actually restart on failure
Date: Mon, 17 Aug 2026 20:26:23 +0000
Message-ID: <553704.patch.6dade6bdf66e@nixpkgs.nixlore.dev>
In-Reply-To: <553704@nixpkgs.nixlore.dev>
References: <553704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553704/commits/6dade6bdf66ee49f69e02daf7e9c6afead8644c8
X-GitHub-Login: eiskasten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 7bce714b2a0b..ecc805c3cba6 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -475,6 +475,8 @@ let
             # This avoids eating them all up if something is misconfigured upon the first try.
             RestartSec = 15 * 60;
 
+            Restart = "on-failure";
+
             # Keep in mind that these directories will be deleted if the user runs
             # systemctl clean --what=state
             # acme/.lego/${cert} is listed for this reason.
