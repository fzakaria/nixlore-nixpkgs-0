From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prow: fix checkPhase on darwin sandbox
Date: Wed, 12 Nov 2025 14:47:01 +0000
Message-ID: <460953.patch.218aa059684d@nixpkgs.nixlore.dev>
In-Reply-To: <460953@nixpkgs.nixlore.dev>
References: <460953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460953/commits/218aa059684dd81dae50f94f5f71fd4b84b6266c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prow/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/prow/package.nix b/pkgs/by-name/pr/prow/package.nix
index b9b9bdcb1eb4..663149931fae 100644
--- a/pkgs/by-name/pr/prow/package.nix
+++ b/pkgs/by-name/pr/prow/package.nix
@@ -65,6 +65,10 @@ buildGoModule rec {
 
   nativeCheckInputs = [ gitMinimal ];
 
+  # Workaround for: panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
+  # ref: https://github.com/NixOS/nix/pull/1646
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [ "--version=branch" ];
