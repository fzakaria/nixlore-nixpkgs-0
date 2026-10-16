From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-npm-deps: enable structuredAttrs
Date: Fri, 16 Oct 2026 19:15:54 +0000
Message-ID: <574943.patch.fd9787480189@nixpkgs.nixlore.dev>
In-Reply-To: <574943@nixpkgs.nixlore.dev>
References: <574943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574943/commits/fd9787480189e36e352342c1922ab2c3c306482c
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/prefetch-npm-deps/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
index 2875c9291dec..ff0b4e73bd03 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/prefetch-npm-deps/default.nix
@@ -20,6 +20,8 @@
     pname = "prefetch-npm-deps";
     version = (lib.importTOML ./Cargo.toml).package.version;
 
+    __structuredAttrs = true;
+
     src = lib.cleanSourceWith {
       src = ./.;
       filter =
