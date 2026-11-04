From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.vcfloat: add releases 2.1, 2.4 and 2.4.1
Date: Wed, 04 Nov 2026 15:31:52 +0000
Message-ID: <583210.patch.584a8b16859b@nixpkgs.nixlore.dev>
In-Reply-To: <583210@nixpkgs.nixlore.dev>
References: <583210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583210/commits/584a8b16859b405890639cef68b3d612d55a6b96
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of them becomes a default: 2.4 and 2.4.1 need Interval below
4.11.5, and 2.1 needs Interval below 4.8.0, so they are reachable by
overriding both the version and interval. The 2.1 tag has no v prefix.

Built 2.4.1 on Rocq 9.1 and 2.4 on Rocq 9.0 with Interval 4.11.3, and
2.1 on Coq 8.16 with Interval 4.7.0.
---
 pkgs/development/rocq-modules/vcfloat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/rocq-modules/vcfloat/default.nix b/pkgs/development/rocq-modules/vcfloat/default.nix
index 090de4d3e72b..0778af7781a8 100644
--- a/pkgs/development/rocq-modules/vcfloat/default.nix
+++ b/pkgs/development/rocq-modules/vcfloat/default.nix
@@ -39,9 +39,14 @@ let
         }
       ] null;
     release."2.4.2".hash = "sha256-IpsPFEWSlCPtZ3LwikhE4Z+/ICqCpbC6GZAXCQxy7w8=";
+    release."2.4.1".hash = "sha256-AVm4Gj1vxus0Jqvpy5uX5Zy21X1wEMXcqikWAdxEJCk=";
+    release."2.4".hash = "sha256-jA0Ch/efxg2VL9+lFj3JVq+fKhiwMkPUMvGZF2HGPVY=";
     release."2.3".hash = "sha256-fV7w/kYTpcBxrHFzEvx+eydDHbGH05/seucrgSjKK3w=";
     release."2.2".hash = "sha256-PyMm84ZYh+dOnl8Kk2wlYsQ+S/d1Hsp6uv2twTedEPg=";
     release."2.1.1".hash = "sha256-bd/XSQhyFUAnSm2bhZEZBWB6l4/Ptlm9JrWu6w9BOpw=";
+    release."2.1".hash = "sha256-6h0oA1nnKX2MDOpdLPw1+0zJ7sPBEcyPzkSnsFNZkN8=";
+    # The 2.1 tag, unlike the later ones, has no v prefix.
+    release."2.1".rev = "2.1";
     releaseRev = v: "v${v}";
 
     propagatedBuildInputs = [
