From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnv: Enable structuredAttrs
Date: Thu, 25 Jun 2026 14:30:57 +0000
Message-ID: <535295.patch.8a6cb8c20dae@nixpkgs.nixlore.dev>
In-Reply-To: <535295@nixpkgs.nixlore.dev>
References: <535295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535295/commits/8a6cb8c20dae81e34b1acede080d4614a55816ff
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 2c6a297cb7cb..b3406d062449 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -348,6 +348,8 @@ runCommandLocal name
     // {
       inherit nativeBuildInputs;
 
+      __structuredAttrs = true;
+
       passthru = passthru // {
         env =
           runCommandLocal "${name}-shell-env"
