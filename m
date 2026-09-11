From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perf-linux: add license
Date: Fri, 11 Sep 2026 00:12:10 +0000
Message-ID: <562039.patch.adffb7ff05b4@nixpkgs.nixlore.dev>
In-Reply-To: <562039@nixpkgs.nixlore.dev>
References: <562039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562039/commits/adffb7ff05b4fdadd0d917c1207df4e4749bc14a
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
index 4824a7bcc91d..52ecffffed34 100644
--- a/pkgs/by-name/pe/perf/package.nix
+++ b/pkgs/by-name/pe/perf/package.nix
@@ -48,6 +48,8 @@ let
     installPhase = ''
       install -D -m 0755 -t $out/share/d3-flame-graph/ ./dist/templates/*
     '';
+
+    meta.license = lib.licenses.asl20;
   };
 in
 
@@ -172,5 +174,6 @@ stdenv.mkDerivation {
     mainProgram = "perf";
     maintainers = with lib.maintainers; [ tobim ];
     platforms = lib.platforms.linux;
+    inherit (linux_latest.meta) license;
   };
 }
