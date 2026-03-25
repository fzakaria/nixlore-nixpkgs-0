From: "kittyandrew" <andrew@kittymail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] grafana-to-ntfy: 2026.3.15 -> 2026.4.29
Date: Wed, 25 Mar 2026 11:43:17 +0000
Message-ID: <503343.patch.eec2e429eaa2@nixpkgs.nixlore.dev>
In-Reply-To: <503343@nixpkgs.nixlore.dev>
References: <503343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503343/commits/eec2e429eaa232fee4e032a1e6ebaf33617255b6
X-GitHub-Login: kittyandrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security advisory updates only — no code changes since 2026.3.15:

- rustls-webpki: 0.103.10 -> 0.103.13 (GHSA-82j2-j2ch-gfr8: DoS via
  panic on malformed CRL BIT STRING; also fixes name constraint bugs)
- rand: 0.8.5 -> 0.8.6 / 0.9.2 -> 0.9.4 (RUSTSEC-2026-0097)

NixOS test still passes; cargo audit reports 0 vulnerabilities.
---
 pkgs/by-name/gr/grafana-to-ntfy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-to-ntfy/package.nix b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
index 95718926ed28..498ef0b25a47 100644
--- a/pkgs/by-name/gr/grafana-to-ntfy/package.nix
+++ b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "grafana-to-ntfy";
-  version = "2026.3.15";
+  version = "2026.4.29";
 
   src = fetchFromGitHub {
     owner = "kittyandrew";
     repo = "grafana-to-ntfy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jK/UTgazDlVaIAD0AM61i0dAVX41LCPJFGf1tfMhNk0=";
+    hash = "sha256-ac0T8SNCDH9kQTKIfYn9KinnrSCYIBpNByO6NQ8UntA=";
   };
 
-  cargoHash = "sha256-/e9dDcoablMSLb8q0DPUqNExPny13fm/xBhUT46hkXQ=";
+  cargoHash = "sha256-RuWXlofcruR69sg+RO2v1DBgxaPEyu8TeZEiZP7rBV8=";
 
   # No unit tests; all testing is NixOS VM-based integration tests
   doCheck = false;
