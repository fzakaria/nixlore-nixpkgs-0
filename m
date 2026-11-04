From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.vcfloat: support Rocq 9.0 to 9.2
Date: Wed, 04 Nov 2026 15:31:51 +0000
Message-ID: <583210.patch.eecaf3363e1e@nixpkgs.nixlore.dev>
In-Reply-To: <583210@nixpkgs.nixlore.dev>
References: <583210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583210/commits/eecaf3363e1e2198bb3b9f2d88a270ab04c2ec74
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VCFloat 2.4.2 supports Rocq 9.0 to 9.2 with Interval 4.11.5 and
CompCert 3.18, the versions nixpkgs builds for those releases, so it
becomes the default there. Rocq 9 had no vcfloat before.
---
 pkgs/development/rocq-modules/vcfloat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/rocq-modules/vcfloat/default.nix b/pkgs/development/rocq-modules/vcfloat/default.nix
index d638a3f4126b..090de4d3e72b 100644
--- a/pkgs/development/rocq-modules/vcfloat/default.nix
+++ b/pkgs/development/rocq-modules/vcfloat/default.nix
@@ -21,6 +21,10 @@ let
     defaultVersion =
       with lib.versions;
       lib.switch coq.coq-version [
+        {
+          case = range "9.0" "9.2";
+          out = "2.4.2";
+        }
         {
           case = isEq "8.20";
           out = "2.3";
@@ -34,6 +38,7 @@ let
           out = "2.1.1";
         }
       ] null;
+    release."2.4.2".hash = "sha256-IpsPFEWSlCPtZ3LwikhE4Z+/ICqCpbC6GZAXCQxy7w8=";
     release."2.3".hash = "sha256-fV7w/kYTpcBxrHFzEvx+eydDHbGH05/seucrgSjKK3w=";
     release."2.2".hash = "sha256-PyMm84ZYh+dOnl8Kk2wlYsQ+S/d1Hsp6uv2twTedEPg=";
     release."2.1.1".hash = "sha256-bd/XSQhyFUAnSm2bhZEZBWB6l4/Ptlm9JrWu6w9BOpw=";
