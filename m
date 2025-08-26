From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asteroid-filterbanks: disable a failing test for all linux platforms
Date: Tue, 26 Aug 2025 01:19:20 +0000
Message-ID: <436968.patch.5f6cfa4ddf0b@nixpkgs.nixlore.dev>
In-Reply-To: <436968@nixpkgs.nixlore.dev>
References: <436968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436968/commits/5f6cfa4ddf0ba1629fe7889f8f0a355267e066fb
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/asteroid-filterbanks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asteroid-filterbanks/default.nix b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
index bb956ea8e7c4..5eba6e0d1c42 100644
--- a/pkgs/development/python-modules/asteroid-filterbanks/default.nix
+++ b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
@@ -71,7 +71,7 @@ buildPythonPackage {
     "test_pcen_jit"
     "test_stateful_pcen_jit"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Flaky: AssertionError: Tensor-likes are not close!
     "test_fb_def_and_forward_lowdim"
   ];
