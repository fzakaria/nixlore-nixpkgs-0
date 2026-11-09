From: "Lucas Chiesa" <lucas.chiesa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nats-exporter: fix tests with Go 1.27
Date: Mon, 09 Nov 2026 21:56:15 +0000
Message-ID: <585721.patch.f3437117c18a@nixpkgs.nixlore.dev>
In-Reply-To: <585721@nixpkgs.nixlore.dev>
References: <585721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585721/commits/f3437117c18af1a360f5c3f03c62fe9e772c7467
X-GitHub-Login: tulku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go 1.27 removed the x509sha1 GODEBUG; the tests pass without it.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pr/prometheus-nats-exporter/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nats-exporter/package.nix b/pkgs/by-name/pr/prometheus-nats-exporter/package.nix
index afefda630b22..09424e5fb687 100644
--- a/pkgs/by-name/pr/prometheus-nats-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nats-exporter/package.nix
@@ -20,11 +20,6 @@ buildGoModule rec {
 
   vendorHash = "sha256-07cltrtsiSzIh9C5exVApbm8QtKqD2RK7w753e34pCE=";
 
-  preCheck = ''
-    # Fix `insecure algorithm SHA1-RSA` problem
-    export GODEBUG=x509sha1=1;
-  '';
-
   ldflags = [
     "-s"
     "-w"
