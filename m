From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vectorcode: update chromadb dependency override
Date: Thu, 29 Oct 2026 13:32:47 +0000
Message-ID: <580508.patch.27e0caf75093@nixpkgs.nixlore.dev>
In-Reply-To: <580508@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508/commits/27e0caf7509387c89fab77cbd7ad1351ae33c738
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since main chromadb package removed those
---
 pkgs/by-name/ve/vectorcode/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 574c2e67471c..29a6cc6e307b 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -45,7 +45,9 @@ let
         ];
         dependencies = old.dependencies ++ [
           self.chroma-hnswlib
+          self.fastapi
           self.posthog
+          self.opentelemetry-instrumentation-fastapi
         ];
 
         # The base package disables additional tests, so explicitly override
