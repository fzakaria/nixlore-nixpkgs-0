From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.TestLWPUserAgent: skip network tests
Date: Sat, 21 Nov 2026 03:28:48 +0000
Message-ID: <591139.patch.2c3b4bf87dd9@nixpkgs.nixlore.dev>
In-Reply-To: <591139@nixpkgs.nixlore.dev>
References: <591139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591139/commits/2c3b4bf87dd9e373870a67841eaaef8e9d16c456
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6dd44023e24c..1b6a187398a7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -34736,6 +34736,9 @@ with self;
       TestRequiresInternet
       TestWarnings
     ];
+    preCheck = ''
+      export NO_NETWORK_TESTING=1
+    '';
     meta = {
       description = "LWP::UserAgent suitable for simulating and testing network calls";
       homepage = "https://github.com/karenetheridge/Test-LWP-UserAgent";
