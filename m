From: "sophiebsw" <sophiebsw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildFHSEnv: enable strictDeps
Date: Thu, 23 Jul 2026 19:04:30 +0000
Message-ID: <544967.patch.ab79b9b43a8f@nixpkgs.nixlore.dev>
In-Reply-To: <544967@nixpkgs.nixlore.dev>
References: <544967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544967/commits/ab79b9b43a8fe98874ab183354f067eaf2fac17c
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index b3406d062449..d1151b2befa2 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -349,6 +349,7 @@ runCommandLocal name
       inherit nativeBuildInputs;
 
       __structuredAttrs = true;
+      strictDeps = true;
 
       passthru = passthru // {
         env =
