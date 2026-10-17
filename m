From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] mcstatus: migrate to by-name
Date: Sat, 17 Oct 2026 11:38:00 +0000
Message-ID: <575218.patch.37e8972777b1@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/37e8972777b1ff63879651001c57d0c09e5c4aba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcstatus/package.nix | 1 +
 pkgs/top-level/all-packages.nix      | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/mc/mcstatus/package.nix

diff --git a/pkgs/by-name/mc/mcstatus/package.nix b/pkgs/by-name/mc/mcstatus/package.nix
new file mode 100644
index 000000000000..3c1043bb0d12
--- /dev/null
+++ b/pkgs/by-name/mc/mcstatus/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.mcstatus
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 786c651749aa..b3cfffe1a312 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2186,8 +2186,6 @@ with pkgs;
 
   man = man-db;
 
-  mcstatus = with python3Packages; toPythonApplication mcstatus;
-
   miniupnpd-nftables = miniupnpd.override { firewall = "nftables"; };
 
   mitmproxy = with python3Packages; toPythonApplication mitmproxy;
