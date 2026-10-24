From: "tioan" <tioan@dunwyn.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gotenberg: disable the OpenTelemetry exporters by default
Date: Sat, 24 Oct 2026 17:36:15 +0000
Message-ID: <578405.patch.3642dd300b05@nixpkgs.nixlore.dev>
In-Reply-To: <578405@nixpkgs.nixlore.dev>
References: <578405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578405/commits/3642dd300b05c5c5f4babf5d42dd57bf7510d445
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotenberg up to 8.36 exports traces, metrics and logs via OTLP to
localhost:4318 unless told otherwise, and logs an error for every failed
upload when no collector is listening. The official image sets all three
exporters to "none"; do the same, overridable for anyone who runs a
collector. OTEL_SDK_DISABLED is not honoured by Gotenberg.

Not needed on master: Gotenberg 8.37.0 keeps every signal off unless its
exporter is configured (gotenberg/gotenberg#1643).

Not-cherry-picked-because: master has Gotenberg 8.37+, which keeps telemetry off unless an exporter is configured (gotenberg/gotenberg#1643)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/misc/gotenberg.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
index eb924966b4b2..ff6ff4479e92 100644
--- a/nixos/modules/services/misc/gotenberg.nix
+++ b/nixos/modules/services/misc/gotenberg.nix
@@ -301,6 +301,12 @@ in
         # Needed for LibreOffice to work correctly.
         # https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2418330936
         HOME = "/run/gotenberg";
+        # Same defaults as the official image; without a collector on
+        # localhost:4318 every export attempt logs an error.
+        # https://github.com/gotenberg/gotenberg/blob/v8.36.0/build/Dockerfile#L207-L209
+        OTEL_TRACES_EXPORTER = lib.mkDefault "none";
+        OTEL_METRICS_EXPORTER = lib.mkDefault "none";
+        OTEL_LOGS_EXPORTER = lib.mkDefault "none";
       };
       serviceConfig = {
         Type = "simple";
