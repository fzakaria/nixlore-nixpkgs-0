From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support: set pname and version
Date: Sun, 01 Feb 2026 19:16:57 +0000
Message-ID: <486003.patch.a09dae6d4041@nixpkgs.nixlore.dev>
In-Reply-To: <486003@nixpkgs.nixlore.dev>
References: <486003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486003/commits/a09dae6d4041a5d07805049a76c7f99d82383016
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 645090be02d4..6dace31127f9 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -755,6 +755,8 @@ rec {
           # but users are likely passing non-substitution arguments through substitutions
           # turn off __structuredAttrs to unbreak substituteAll
           __structuredAttrs = false;
+          pname = name;
+          inherit (lib.trivial) version;
           inherit meta;
           inherit depsTargetTargetPropagated;
           inherit propagatedBuildInputs;
