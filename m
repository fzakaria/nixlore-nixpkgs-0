From: "jstrattonsmith" <49959196+jstrattonsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coqPackages.vscoq-language-server: 2.2.6 -> 2.3.3
Date: Sun, 09 Nov 2025 23:15:20 +0000
Message-ID: <460186.patch.d03b7559109c@nixpkgs.nixlore.dev>
In-Reply-To: <460186@nixpkgs.nixlore.dev>
References: <460186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460186/commits/d03b7559109c72a9342bddfe4c70b1c1b77087f4
X-GitHub-Login: jstrattonsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be compatible with VSRocq release.
---
 pkgs/development/coq-modules/vscoq-language-server/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
index 0812d1d950ae..ceec12c89859 100644
--- a/pkgs/development/coq-modules/vscoq-language-server/default.nix
+++ b/pkgs/development/coq-modules/vscoq-language-server/default.nix
@@ -16,6 +16,7 @@ let
     in
     with lib.versions;
     lib.switch coq.coq-version [
+      (case (range "8.18" "9.1") "2.3.3")
       (case (range "8.18" "9.1") "2.2.6")
       (case (range "8.18" "8.20") "2.2.1")
       (case (range "8.18" "8.19") "2.1.2")
@@ -41,6 +42,8 @@ let
     release."2.2.5".sha256 = "sha256-XyIjwem/yS7UIpQATNixgKkrMOHHs74nkAOvpU5WG1k=";
     release."2.2.6".rev = "v2.2.6";
     release."2.2.6".sha256 = "sha256-J8nRTAwN6GBEYgqlXa2kkkrHPatXsSObQg9QUQoZhgE=";
+    release."2.3.3".rev = "v2.3.3";
+    release."2.3.3".sha256 = "sha256-wgn28wqWhZS4UOLUblkgXQISgLV+XdSIIEMx9uMT/ig=";
     inherit location;
   };
   fetched = fetch (if version != null then version else defaultVersion);
