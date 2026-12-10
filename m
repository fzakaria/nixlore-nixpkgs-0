From: "h" <h@h.wer.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gum: fix reproducibility
Date: Thu, 10 Dec 2026 08:55:59 +0000
Message-ID: <600241.patch.286930f86b11@nixpkgs.nixlore.dev>
In-Reply-To: <600241@nixpkgs.nixlore.dev>
References: <600241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600241/commits/286930f86b1181ee485bcf794caae75146f91203
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gum/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/gum/package.nix b/pkgs/by-name/gu/gum/package.nix
index 179ef670f549..0e45cfe82ae3 100644
--- a/pkgs/by-name/gu/gum/package.nix
+++ b/pkgs/by-name/gu/gum/package.nix
@@ -17,12 +17,19 @@ buildGoModule (finalAttrs: {
     hash = "sha256-KTRoxYeAT3t4GLWrgmJ6AUD5jnmB3iWBRtqSRzd3z0U=";
   };
 
-  vendorHash = "sha256-HkBg28oJw5wkK221T79D2shQ+ZdK+EJFemYU2xNhBA0=";
+  vendorHash = "sha256-vq34yfdW9phrnsHwWNoLB9+35pZP4o7AUuPcs9oAtbs=";
 
   nativeBuildInputs = [
     installShellFiles
   ];
 
+  overrideModAttrs = {
+    postBuild = ''
+      substituteInPlace vendor/github.com/muesli/mango/mango.go \
+        --replace-fail "time.Now()" "time.Date(1970, 1, 1, 0, 0, 0, 0, time.UTC)"
+    '';
+  };
+
   ldflags = [
     "-s"
     "-w"
