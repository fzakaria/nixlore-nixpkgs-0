From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snouty: fix build in darwin sandbox
Date: Fri, 03 Jul 2026 01:14:02 +0000
Message-ID: <537997.patch.571060597e46@nixpkgs.nixlore.dev>
In-Reply-To: <537997@nixpkgs.nixlore.dev>
References: <537997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537997/commits/571060597e46c0fd007b55de6257e40ebb4a36bd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise fails as:

```
Message:  Failed to bind an OS port for a mock server.: Os { code: 1,
kind: PermissionDenied, message: "Operation not permitted" }
```
---
 pkgs/by-name/sn/snouty/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 2f9609b9b534..a90de3f44066 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -43,6 +43,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   useNextest = true;
 
+  # Tests use wiremock, which needs to bind to a local port.
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
     podman
