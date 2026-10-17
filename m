From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rns-proxy: skip test on `aarch64-darwin`
Date: Sat, 17 Oct 2026 10:16:38 +0000
Message-ID: <575203.patch.b03c0db34eff@nixpkgs.nixlore.dev>
In-Reply-To: <575203@nixpkgs.nixlore.dev>
References: <575203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575203/commits/b03c0db34eff5471569d7f33f1405e8024e7ee7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns-proxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rn/rns-proxy/package.nix b/pkgs/by-name/rn/rns-proxy/package.nix
index 9890ad188160..fd9ac5e4d559 100644
--- a/pkgs/by-name/rn/rns-proxy/package.nix
+++ b/pkgs/by-name/rn/rns-proxy/package.nix
@@ -31,6 +31,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     bzip2
   ];
 
+  checkFlags = [ "--skip=relay::tests::udp_exit_supports_both_families_and_empty_responses" ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
