From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bigquery-emulator: fix build with Go 1.27
Date: Thu, 26 Nov 2026 10:41:30 +0000
Message-ID: <593548.patch.ff6d85c062ea@nixpkgs.nixlore.dev>
In-Reply-To: <593548@nixpkgs.nixlore.dev>
References: <593548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593548/commits/ff6d85c062eabe4fc485573ca860f098fd05fd76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit b8d1da885b0f615b637fb6509ddebbe25ed10aa0)
---
 pkgs/by-name/bi/bigquery-emulator/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/bi/bigquery-emulator/package.nix b/pkgs/by-name/bi/bigquery-emulator/package.nix
index 8922c9217508..12513d38fddc 100644
--- a/pkgs/by-name/bi/bigquery-emulator/package.nix
+++ b/pkgs/by-name/bi/bigquery-emulator/package.nix
@@ -27,6 +27,14 @@ buildGoModule.override
       rm -r internal/cmd/generator
     '';
 
+    tags = [
+      # grpc uses http2.TrailerPrefix, which x/net only defines on Go 1.27 with http2legacy
+      # https://github.com/golang/net/commit/49810da71b9026da9e0d028a6ad8c7730c52d9c4
+      # https://github.com/grpc/grpc-go/issues/9206
+      # Drop once upstream bumps x/net: https://github.com/goccy/bigquery-emulator/pull/497
+      "http2legacy"
+    ];
+
     ldflags = [ "-s -w -X main.version=${finalAttrs.version} -X main.revision=v${finalAttrs.version}" ];
 
     doCheck = false;
