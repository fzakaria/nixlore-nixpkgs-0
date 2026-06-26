From: "Geoff Davis" <146506+geoffdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliamp: skip unix-socket IPC test on darwin
Date: Fri, 26 Jun 2026 05:56:49 +0000
Message-ID: <535492.patch.ee05ccea28cd@nixpkgs.nixlore.dev>
In-Reply-To: <535492@nixpkgs.nixlore.dev>
References: <535492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535492/commits/ee05ccea28cd7725727ed5fee253500cf4b71504
X-GitHub-Login: geoffdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TestServerMultipleRequestsSameConnection binds a unix-domain socket
under the sandbox build directory. On Darwin that path (107 bytes)
exceeds the 104-byte sun_path limit, so bind() fails with EINVAL and
the build fails. The path stays under the 108-byte Linux limit, so
Hydra never catches it. Skip just that test on Darwin.
---
 pkgs/by-name/cl/cliamp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
index 0c28952a16a3..04647e2fb1b8 100644
--- a/pkgs/by-name/cl/cliamp/package.nix
+++ b/pkgs/by-name/cl/cliamp/package.nix
@@ -54,6 +54,13 @@ buildGoModule (finalAttrs: {
   # this is set due to failure of testset `net/http/httptest` on darwin
   __darwinAllowLocalNetworking = true;
 
+  # TestServerMultipleRequestsSameConnection binds a unix-domain socket inside
+  # the build sandbox; on Darwin that path exceeds the 104-byte sun_path limit,
+  # so bind() fails with EINVAL. Skip just that test there.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-skip=^TestServerMultipleRequestsSameConnection$"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
