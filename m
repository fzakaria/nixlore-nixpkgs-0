From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: allow darwin networking
Date: Mon, 20 Oct 2025 03:21:19 +0000
Message-ID: <453695.patch.85cbe2fb6707@nixpkgs.nixlore.dev>
In-Reply-To: <453695@nixpkgs.nixlore.dev>
References: <453695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453695/commits/85cbe2fb6707aa4a4b4f92de86c9f44bc534d804
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 0d4e99a4394b..7d4887638ee1 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -257,6 +257,8 @@ let
         patchShebangs util
       '';
 
+      __darwinAllowLocalNetworking = true;
+
       postInstall =
         (
           if static then
