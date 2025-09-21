From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cosmic-initial-setup: enable cargo-auditable
Date: Sun, 21 Sep 2025 21:14:40 +0000
Message-ID: <445070.patch.d3ba28e00b96@nixpkgs.nixlore.dev>
In-Reply-To: <445070@nixpkgs.nixlore.dev>
References: <445070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445070/commits/d3ba28e00b967d0a7c7d02cab1ba4a53ebb1d53c
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-initial-setup/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
index 63558e905a57..3a8cafe7f796 100644
--- a/pkgs/by-name/co/cosmic-initial-setup/package.nix
+++ b/pkgs/by-name/co/cosmic-initial-setup/package.nix
@@ -27,14 +27,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [ "nixos" ];
 
-  # cargo-auditable fails during the build when compiling the `crabtime::function`
-  # procedural macro. It panics because the `--out-dir` flag is not passed to
-  # the rustc wrapper.
-  #
-  # Reported this issue upstream in:
-  # https://github.com/rust-secure-code/cargo-auditable/issues/225
-  auditable = false;
-
   nativeBuildInputs = [
     libcosmicAppHook
     just
