From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] prometheus-varnish-exporter: drop
Date: Tue, 13 Oct 2026 06:27:25 +0000
Message-ID: <573506.patch.e62596c68e97@nixpkgs.nixlore.dev>
In-Reply-To: <573506@nixpkgs.nixlore.dev>
References: <573506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573506/commits/e62596c68e971a9ff890c231ece21f68536d4e2b
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream, depends on EOL varnish.
---
 .../prometheus-varnish-exporter/package.nix   | 39 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/pr/prometheus-varnish-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-varnish-exporter/package.nix b/pkgs/by-name/pr/prometheus-varnish-exporter/package.nix
deleted file mode 100644
index 772069ddeb06..000000000000
--- a/pkgs/by-name/pr/prometheus-varnish-exporter/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-  varnish,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "prometheus_varnish_exporter";
-  version = "1.6.1";
-
-  src = fetchFromGitHub {
-    owner = "jonnenauha";
-    repo = "prometheus_varnish_exporter";
-    rev = version;
-    hash = "sha256-1sUzKLNkLP/eX0wYSestMAJpjAmX1iimjYoFYb6Mgpc=";
-  };
-
-  vendorHash = "sha256-P2fR0U2O0Y4Mci9jkAMb05WR+PrpuQ59vbLMG5b9KQI=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram $out/bin/prometheus_varnish_exporter \
-      --prefix PATH : "${varnish}/bin"
-  '';
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) varnish; };
-
-  meta = {
-    homepage = "https://github.com/jonnenauha/prometheus_varnish_exporter";
-    description = "Varnish exporter for Prometheus";
-    mainProgram = "prometheus_varnish_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ MostAwesomeDude ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1d272a3d725b..099741c73e84 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2162,6 +2162,7 @@ mapAliases {
   proj_7 = throw "proj_7 has been removed, as it was broken and unused"; # Added 2025-09-16
   prometheus-dmarc-exporter = throw "'prometheus-dmarc-exporter' has been renamed to/replaced by 'dmarc-metrics-exporter'"; # Converted to throw 2025-10-27
   prometheus-dovecot-exporter = throw "'prometheus-dovecot-exporter' has been renamed to/replaced by 'dovecot_exporter'"; # Converted to throw 2025-10-27
+  prometheus-varnish-exporter = throw "'prometheus-varnish-exporter' has been removed from Nixpkgs, as it is unmaintained and depends on the EOL 'varnish' package.";
   promtail = throw "promtail has been removed, as it reached its end of life. Consider migrating to 'grafana-alloy' or 'fluent-bit'"; # Added 2026-03-30
   prosody-filer = throw "'prosody-filer' has been removed because it was discontinued upstream. Use Prosody's built-in 'services.prosody.httpFileShare' support or Rusty Filer instead."; # Added 2026-09-02
   protobuf3_21 = throw "'protobuf3_21' has been renamed to/replaced by 'protobuf_21'"; # Converted to throw 2025-10-27
