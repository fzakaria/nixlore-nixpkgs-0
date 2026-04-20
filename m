From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus: Allow local networking on Darwin for assets build
Date: Mon, 20 Apr 2026 19:12:19 +0000
Message-ID: <511840.patch.444fdee5efa8@nixpkgs.nixlore.dev>
In-Reply-To: <511840@nixpkgs.nixlore.dev>
References: <511840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511840/commits/444fdee5efa8deb141c50c431208e8df29c853ae
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The npm test suite performs a localhost DNS lookup which fails in the
Darwin sandbox without this.
---
 pkgs/by-name/pr/prometheus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index 703fbda70fd0..40cfe2fec8f0 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -63,6 +63,8 @@ let
 
     env.CI = true;
 
+    __darwinAllowLocalNetworking = true;
+
     doCheck = true;
     checkPhase = ''
       runHook preCheck
