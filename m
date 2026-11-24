From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lagrange-tui: migrate to by-name
Date: Tue, 24 Nov 2026 00:02:25 +0000
Message-ID: <592332.patch.87ed4ece290a@nixpkgs.nixlore.dev>
In-Reply-To: <592332@nixpkgs.nixlore.dev>
References: <592332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592332/commits/87ed4ece290a0ef6a24cd3a6527709b581497b13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lagrange-tui/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 9 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/la/lagrange-tui/package.nix

diff --git a/pkgs/by-name/la/lagrange-tui/package.nix b/pkgs/by-name/la/lagrange-tui/package.nix
new file mode 100644
index 000000000000..e08eb67dc788
--- /dev/null
+++ b/pkgs/by-name/la/lagrange-tui/package.nix
@@ -0,0 +1,9 @@
+{ lagrange }:
+
+# nixpkgs-update: no auto update
+(lagrange.override { enableTUI = true; }).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    inherit (oldAttrs.meta) description;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b59bc332495c..1d862fb0cd21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2113,8 +2113,6 @@ with pkgs;
   };
   logstash = logstash7;
 
-  lagrange-tui = lagrange.override { enableTUI = true; };
-
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
