From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reader: allow local networking for tests on darwin
Date: Tue, 06 Oct 2026 05:17:55 +0000
Message-ID: <570757.patch.c37cb9e83cf8@nixpkgs.nixlore.dev>
In-Reply-To: <570757@nixpkgs.nixlore.dev>
References: <570757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570757/commits/c37cb9e83cf8ba19887aff2c22c317df595b5de1
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/reader/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
index 68e7ffbff3d5..2a8d2eec4adf 100644
--- a/pkgs/by-name/re/reader/package.nix
+++ b/pkgs/by-name/re/reader/package.nix
@@ -20,6 +20,9 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  # tests start httptest servers on localhost
+  __darwinAllowLocalNetworking = true;
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd reader \
       --bash <($out/bin/reader completion bash) \
