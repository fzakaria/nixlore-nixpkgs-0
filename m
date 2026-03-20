From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oras: fix tests on darwin
Date: Fri, 20 Mar 2026 10:57:52 +0000
Message-ID: <501585.patch.caa8e339dfb6@nixpkgs.nixlore.dev>
In-Reply-To: <501585@nixpkgs.nixlore.dev>
References: <501585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501585/commits/caa8e339dfb673930633f6a09cd5c0ee6089a447
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/oras/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/or/oras/package.nix b/pkgs/by-name/or/oras/package.nix
index 92bdce4c59ab..df6c933ad94a 100644
--- a/pkgs/by-name/or/oras/package.nix
+++ b/pkgs/by-name/or/oras/package.nix
@@ -11,6 +11,9 @@ buildGoModule (finalAttrs: {
   pname = "oras";
   version = "1.3.3";
 
+  # required for tests
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "oras-project";
     repo = "oras";
