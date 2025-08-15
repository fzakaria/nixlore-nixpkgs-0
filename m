From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kanidm_1_7: 1.7.1 -> 1.7.2
Date: Fri, 15 Aug 2025 19:18:39 +0000
Message-ID: <434044.patch.b61602657442@nixpkgs.nixlore.dev>
In-Reply-To: <434044@nixpkgs.nixlore.dev>
References: <434044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434044/commits/b61602657442ce474879dd94a4baf71efb5f7d65
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kanidm/kanidm/releases/tag/v1.7.2
---
 pkgs/by-name/ka/kanidm/1_7.nix                              | 6 +++---
 .../ka/kanidm/provision-patches/1_7/recover-account.patch   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kanidm/1_7.nix b/pkgs/by-name/ka/kanidm/1_7.nix
index 718975bfcc14..ac135ebcddf8 100644
--- a/pkgs/by-name/ka/kanidm/1_7.nix
+++ b/pkgs/by-name/ka/kanidm/1_7.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.7.1";
-  hash = "sha256-CG4s6fYxTM2I/kFjD905g8/DSFkyB+0pnGVXgyRXtlE=";
-  cargoHash = "sha256-9bE3hSCFBJF8f3Lm5SzEuDtEpJBbCBijUDfqGiPnRsc=";
+  version = "1.7.2";
+  hash = "sha256-ETaggYPWxgEx9Vo/8Xehpi3UqkjQO/NAoOsbZxi/DeY=";
+  cargoHash = "sha256-BwrEvtujYlMWG1LNkaNvHlIbrqmEBgbr50xTz+V5KYQ=";
 }
diff --git a/pkgs/by-name/ka/kanidm/provision-patches/1_7/recover-account.patch b/pkgs/by-name/ka/kanidm/provision-patches/1_7/recover-account.patch
index 1892cdf63a19..d022d87d00aa 100644
--- a/pkgs/by-name/ka/kanidm/provision-patches/1_7/recover-account.patch
+++ b/pkgs/by-name/ka/kanidm/provision-patches/1_7/recover-account.patch
@@ -45,9 +45,9 @@ index 90ccb1927..85e31ddef 100644
  pub enum AdminTaskRequest {
 -    RecoverAccount { name: String },
 +    RecoverAccount { name: String, password: Option<String> },
+     DisableAccount { name: String },
      ShowReplicationCertificate,
      RenewReplicationCertificate,
-     RefreshReplicationConsumer,
 @@ -309,8 +309,8 @@ async fn handle_client(
  
          let resp = async {
