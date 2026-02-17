From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sonarr: fix darwin sandbox build
Date: Tue, 17 Feb 2026 00:24:58 +0000
Message-ID: <491217.patch.441f5a38b591@nixpkgs.nixlore.dev>
In-Reply-To: <491217@nixpkgs.nixlore.dev>
References: <491217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491217/commits/441f5a38b591bff64b4473a35bd042a67b2c3273
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index a9b51634a9b9..6f92e0004cba 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -109,6 +109,8 @@ buildDotnetModule {
   doCheck = true;
 
   __darwinAllowLocalNetworking = true; # for tests
+  # vstest.console process failed to connect to testhost process after 90 seconds
+  sandboxProfile = ''(allow network* (remote ip "*:*"))'';
 
   __structuredAttrs = true; # for Copyright property that contains spaces
 
