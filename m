From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nakama: disable telemetry by default
Date: Fri, 10 Oct 2025 22:34:37 +0000
Message-ID: <450822.patch.cd428fac1913@nixpkgs.nixlore.dev>
In-Reply-To: <450822@nixpkgs.nixlore.dev>
References: <450822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450822/commits/cd428fac1913ca0eabce5b02fd8f5f89b8a3b49d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nakama/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/na/nakama/package.nix b/pkgs/by-name/na/nakama/package.nix
index ff1a744d60b9..993d10579855 100644
--- a/pkgs/by-name/na/nakama/package.nix
+++ b/pkgs/by-name/na/nakama/package.nix
@@ -19,6 +19,12 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
+  postPatch = ''
+    substituteInPlace main.go \
+      --replace-fail  'os.Getenv("NAKAMA_TELEMETRY") != "0"' \
+                      'os.Getenv("NAKAMA_TELEMETRY") == "1"'
+  '';
+
   ldflags = [
     "-s"
     "-w"
