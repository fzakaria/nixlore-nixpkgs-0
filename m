From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sysprof: enable strictDeps
Date: Mon, 17 Aug 2026 13:25:49 +0000
Message-ID: <553660.patch.7e5b5a31dca7@nixpkgs.nixlore.dev>
In-Reply-To: <553660@nixpkgs.nixlore.dev>
References: <553660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553660/commits/7e5b5a31dca79f9d063bfade0282abb35722afba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/profiling/sysprof/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
index 6a7b9633aa0a..e83f32b52fdb 100644
--- a/pkgs/development/tools/profiling/sysprof/default.nix
+++ b/pkgs/development/tools/profiling/sysprof/default.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     libunwind
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dsystemdunitdir=lib/systemd/system"
     # In a separate libsysprof-capture package
