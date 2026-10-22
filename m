From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sable-next: init at 26.12.2
Date: Thu, 22 Oct 2026 11:12:12 +0000
Message-ID: <577286.patch.a05cdb98a056@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286/commits/a05cdb98a056b8b4a82ade0568dacd0cd77b00ee
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a98de323f45d..b08a30676beb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8576,6 +8576,12 @@ with pkgs;
     cinny-unwrapped = sable-unwrapped;
   };
 
+  # cinny's wrapper merges a config.json into the frontend, set it with `sable-next.override { conf = { ... }; }`
+  sable-next = callPackage ../by-name/ci/cinny/package.nix {
+    pname = "sable-next";
+    cinny-unwrapped = sable-next-unwrapped;
+  };
+
   maestral = with python3Packages; toPythonApplication maestral;
 
   myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
