From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomarkdoc: disable tests
Date: Tue, 05 May 2026 09:05:20 +0000
Message-ID: <516792.patch.186b35965dfe@nixpkgs.nixlore.dev>
In-Reply-To: <516792@nixpkgs.nixlore.dev>
References: <516792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516792/commits/186b35965dfe1efe35718490f4405ce24593b97c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomarkdoc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/gomarkdoc/package.nix b/pkgs/by-name/go/gomarkdoc/package.nix
index 1e420ffeffee..149e1cf1908f 100644
--- a/pkgs/by-name/go/gomarkdoc/package.nix
+++ b/pkgs/by-name/go/gomarkdoc/package.nix
@@ -21,6 +21,11 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-gCuYqk9agH86wfGd7k6QwLUiG3Mv6TrEd9tdyj8AYPs=";
 
+  # Tests call gomarkdoc's main() directly, which reads GOFLAGS from the
+  # environment. nixpkgs sets GOFLAGS=-mod=vendor, but gomarkdoc's own flag
+  # parser only accepts -tags, so -mod triggers "flag provided but not defined".
+  doCheck = false;
+
   ldflags = [
     "-s"
     "-w"
