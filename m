From: "FireFly" <firefly@firefly.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: show option value more conservatively
Date: Fri, 25 Sep 2026 23:16:31 +0000
Message-ID: <567000.patch.e31070ee4303@nixpkgs.nixlore.dev>
In-Reply-To: <567000@nixpkgs.nixlore.dev>
References: <567000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567000/commits/e31070ee4303c7fd2f94620bea01a11ed95cc7bb
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use safeToPretty helper for showing the option value also in the non-
recursive case.  This avoids fully erroring out when e.g. a suboption
lacks a defined value and we try to (recursively) pretty-print it.
---
 pkgs/by-name/ni/nixos-option/nixos-option.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.nix b/pkgs/by-name/ni/nixos-option/nixos-option.nix
index 9ffe7beb62c6..b7c892980bd5 100644
--- a/pkgs/by-name/ni/nixos-option/nixos-option.nix
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.nix
@@ -125,7 +125,7 @@ let
     in
     lib.concatStringsSep "\n\n" (
       lib.concatLists [
-        (entry true "Value" (toPretty value))
+        (entry true "Value" (safeToPretty value))
         (entry (option ? default) "Default" (toPretty option.default))
         (entry (option ? type) "Type" (option.type.description))
         (entry (option ? description) "Description" (lib.removeSuffix "\n" option.description))
