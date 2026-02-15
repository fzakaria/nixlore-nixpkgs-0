From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] icebreaker: drop
Date: Sun, 15 Feb 2026 21:22:43 +0000
Message-ID: <490832.patch.09ebf1f38d4a@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832/commits/09ebf1f38d4aeea4432515d347c8337fc2bf7f69
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icebreaker/package.nix | 47 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/ic/icebreaker/package.nix

diff --git a/pkgs/by-name/ic/icebreaker/package.nix b/pkgs/by-name/ic/icebreaker/package.nix
deleted file mode 100644
index 2db2493c0b15..000000000000
--- a/pkgs/by-name/ic/icebreaker/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeBinaryWrapper,
-}:
-
-buildGoModule {
-  pname = "icebreaker";
-  version = "0-unstable-2023-08-13";
-
-  src = fetchFromGitHub {
-    owner = "jonhoo";
-    repo = "icebreaker";
-    rev = "71fe0679fcf82ccf458b47585cda09f3ef213155";
-    hash = "sha256-d8x4Q4ZT0qrKWEIRbYVOUjhnkJWOgY0ct/+cjaSh7SU=";
-  };
-
-  proxyVendor = true;
-  vendorHash = "sha256-A0jNy8cUKpfAqocgjdYU7LB4EgIr9tiOCyEaXGQl8TM=";
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share
-    cp -r static templates $out/share
-
-    wrapProgram $out/bin/icebreaker \
-      --chdir $out/share \
-      --set-default GIN_MODE release
-  '';
-
-  meta = {
-    description = "Web app that allows students to ask real-time, anonymous questions during class";
-    homepage = "https://github.com/jonhoo/icebreaker";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "icebreaker";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c979e7345779..e089aa5940da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -990,6 +990,7 @@ mapAliases {
   i3-gaps = throw "'i3-gaps' has been renamed to/replaced by 'i3'"; # Converted to throw 2025-10-27
   i3lock-pixeled = throw "'i3lock-pixeled' has been unmaintained for several years now."; # Converted to throw 2026-01-24
   ibm-sw-tpm2 = throw "ibm-sw-tpm2 has been removed, as it was broken"; # Added 2025-08-25
+  icebreaker = throw "'icebreaker' has been removed as it has been unmaintained upstream since August 2023"; # Added 2026-02-15
   icu69 = throw "ICU 69 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
   igvm-tooling = throw "'igvm-tooling' has been removed as it is poorly maintained upstream and a dependency has been marked insecure."; # Added 2025-09-03
   ikos = throw "ikos has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
