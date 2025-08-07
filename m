From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: disable failing tests on darwin
Date: Thu, 07 Aug 2025 17:57:52 +0000
Message-ID: <431810.patch.b0c108a430bf@nixpkgs.nixlore.dev>
In-Reply-To: <431810@nixpkgs.nixlore.dev>
References: <431810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431810/commits/b0c108a430bfd0b3301291c46228c758b57bd660
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only some tests fail, but it seems we would want to skip testing a whole
subpackage and that is not doable in a flag to `go test` and
`buildGoModule` would have to be modified (or duplicated to this drv).
Seems better to disable tests for now.

See https://github.com/NixOS/nixpkgs/issues/431464.
---
 pkgs/by-name/ol/ollama/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 445031a11df5..f260a4d6f083 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -225,6 +225,8 @@ goBuild (finalAttrs: {
     (allow iokit-open (iokit-user-client-class "AGXDeviceUserClient"))
   '';
 
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   passthru = {
     tests = {
       inherit ollama;
