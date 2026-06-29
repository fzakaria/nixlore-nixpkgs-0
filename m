From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.nnaudio: disable tests on darwin as they fail in the sanbdox
Date: Mon, 29 Jun 2026 15:28:18 +0000
Message-ID: <536703.patch.54ff79438034@nixpkgs.nixlore.dev>
In-Reply-To: <536703@nixpkgs.nixlore.dev>
References: <536703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536703/commits/54ff794380349039b03ca881925aca4b7521a6c9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nnaudio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/nnaudio/default.nix b/pkgs/development/python-modules/nnaudio/default.nix
index ae88cd63096b..4440c896b106 100644
--- a/pkgs/development/python-modules/nnaudio/default.nix
+++ b/pkgs/development/python-modules/nnaudio/default.nix
@@ -64,6 +64,11 @@ buildPythonPackage (finalAttrs: {
     export NUMBA_CACHE_DIR=$(mktemp -d)
   '';
 
+  # urllib3.exceptions.MaxRetryError
+  # On darwin the tests fail to locate the audio files and fallback to downloading them from the
+  # internet
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   disabledTests = [
     # AttributeError: module 'scipy.signal' has no attribute 'blackmanharris'
     "test_cfp_original[cpu]"
