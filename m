From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] libxlsxwriter: split outputs
Date: Fri, 31 Oct 2025 14:29:38 +0000
Message-ID: <457259.patch.4158b6829504@nixpkgs.nixlore.dev>
In-Reply-To: <457259@nixpkgs.nixlore.dev>
References: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259/commits/4158b6829504f21ffcc71ae54cc73bb4df64a043
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxlsxwriter/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libxlsxwriter/package.nix b/pkgs/by-name/li/libxlsxwriter/package.nix
index bb27c39e9632..9a154606d29e 100644
--- a/pkgs/by-name/li/libxlsxwriter/package.nix
+++ b/pkgs/by-name/li/libxlsxwriter/package.nix
@@ -15,6 +15,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libxlsxwriter";
   version = "1.2.4";
 
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.hasSharedLibraries [
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "jmcnamara";
     repo = "libxlsxwriter";
