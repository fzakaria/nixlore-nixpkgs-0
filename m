From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgsUnfree: init
Date: Tue, 19 Aug 2025 19:43:50 +0000
Message-ID: <435082.patch.150d77a72f8b@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082/commits/150d77a72f8b6cf515bfe7506d5459b0cafac649
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/variants.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index fb4890910cdf..e3e713a21792 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -23,6 +23,14 @@ let
     );
 in
 self: super: {
+
+  # Full package set with unfree packages enabled.
+  pkgsUnfree = nixpkgsFun {
+    config = super.config // {
+      allowUnfree = true;
+    };
+  };
+
   pkgsLLVM = nixpkgsFun {
     overlays = [
       (self': super': {
