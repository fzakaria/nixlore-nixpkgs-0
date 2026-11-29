From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flashinfer-jit-cache: modernize provider
Date: Sun, 29 Nov 2026 06:05:49 +0000
Message-ID: <594906.patch.29d34e4aae99@nixpkgs.nixlore.dev>
In-Reply-To: <594906@nixpkgs.nixlore.dev>
References: <594906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594906/commits/29d34e4aae99828c22b73b626d5c862201f3c9fd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/flashinfer-jit-cache/provider.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/provider.nix b/pkgs/development/python-modules/flashinfer-jit-cache/provider.nix
index 94f6d570638d..6f4472c98ffe 100644
--- a/pkgs/development/python-modules/flashinfer-jit-cache/provider.nix
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/provider.nix
@@ -60,6 +60,9 @@ torch.stdenv.mkDerivation {
     postPatch
     ;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     buildPython
     ninja
