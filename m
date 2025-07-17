From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pingvin-share: mark as EOL
Date: Thu, 17 Jul 2025 08:59:36 +0000
Message-ID: <426035.patch.d1fdd1960eb9@nixpkgs.nixlore.dev>
In-Reply-To: <426035@nixpkgs.nixlore.dev>
References: <426035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426035/commits/d1fdd1960eb932b5af886f2be6118418b38aa6ad
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 pkgs/servers/web-apps/pingvin-share/backend.nix   | 3 +++
 pkgs/servers/web-apps/pingvin-share/frontend.nix  | 3 +++
 3 files changed, 8 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 4b0a2c4395d1..7e841fa57a70 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -78,6 +78,8 @@
 
 - The `dovecot` systemd service was renamed from `dovecot2` to `dovecot`. The former is now just an alias. Update any overrides on the systemd unit to the new name.
 
+- The `pingvin-share` package has officially been discontinued by upstream and the package has thus been marked as vulnerable.
+
 - The `yeahwm` package and `services.xserver.windowManager.yeahwm` module were removed due to the package being broken and unmaintained upstream.
 
 - The `services.postgresql` module now sets up a systemd unit `postgresql.target`. Depending on `postgresql.target` guarantees that postgres is in read-write mode and initial/ensure scripts were executed. Depending on `postgresql.service` only guarantees a read-only connection.
diff --git a/pkgs/servers/web-apps/pingvin-share/backend.nix b/pkgs/servers/web-apps/pingvin-share/backend.nix
index 787f9b4870c9..5b2e31a03b36 100644
--- a/pkgs/servers/web-apps/pingvin-share/backend.nix
+++ b/pkgs/servers/web-apps/pingvin-share/backend.nix
@@ -45,6 +45,9 @@ buildNpmPackage {
     downloadPage = "https://github.com/stonith404/pingvin-share/releases";
     changelog = "https://github.com/stonith404/pingvin-share/releases/tag/v${version}";
     license = licenses.bsd2;
+    knownVulnerabilities = [
+      "On June 29, 2025, the pingvin-share project officially ceased development"
+    ];
     maintainers = with maintainers; [ ratcornu ];
   };
 }
diff --git a/pkgs/servers/web-apps/pingvin-share/frontend.nix b/pkgs/servers/web-apps/pingvin-share/frontend.nix
index bf320dd95531..6129399ae89e 100644
--- a/pkgs/servers/web-apps/pingvin-share/frontend.nix
+++ b/pkgs/servers/web-apps/pingvin-share/frontend.nix
@@ -37,6 +37,9 @@ buildNpmPackage {
     downloadPage = "https://github.com/stonith404/pingvin-share/releases";
     changelog = "https://github.com/stonith404/pingvin-share/releases/tag/v${version}";
     license = licenses.bsd2;
+    knownVulnerabilities = [
+      "On June 29, 2025, the pingvin-share project officially ceased development"
+    ];
     maintainers = with maintainers; [ ratcornu ];
   };
 }
