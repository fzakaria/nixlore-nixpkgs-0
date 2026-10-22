From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncps: 0.10.0 -> 0.10.1
Date: Thu, 22 Oct 2026 02:23:34 +0000
Message-ID: <577158.patch.1839585043f5@nixpkgs.nixlore.dev>
In-Reply-To: <577158@nixpkgs.nixlore.dev>
References: <577158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577158/commits/1839585043f5b3307cf3da1a0ee18980142785eb
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kalbasit/ncps/blob/v0.10.1/CHANGELOG.md

0.10.0 fails to build on aarch64-linux because
TestDoRequest_NoBackoffOnFinalAttempt put a wall-clock bound on a retry
run, which loaded builders exceed. 0.10.1 makes those tests assert the
requested backoff delays instead of elapsed time.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/nc/ncps/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 88ad808bba53..cc085fd71b05 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ncps";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "kalbasit";
     repo = "ncps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vVXToN08gT0qUzwfPo8s6nGstd3t9I1fi3lLT50ipLw=";
+    hash = "sha256-6TkcVn3Y7MyjiIQfZGwrGSZY1CZ5K7a1cH2kL44ij5g=";
   };
 
-  vendorHash = "sha256-IKw5st7RwQJul503QopRoc9UYKHR6tzQyXhZV6r/Lj4=";
+  vendorHash = "sha256-Jsz6P2kgc/Gw5QBsPPA4bJx2xjK6ykCX+gznEQubZPI=";
 
   ldflags = [
     "-X github.com/kalbasit/ncps/pkg/ncps.Version=v${finalAttrs.version}"
