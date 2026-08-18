From: "UwU 420" <164377175+uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencloud: allow local networking in Darwin tests
Date: Tue, 18 Aug 2026 13:43:08 +0000
Message-ID: <553925.patch.285d60b4c40b@nixpkgs.nixlore.dev>
In-Reply-To: <553925@nixpkgs.nixlore.dev>
References: <553925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553925/commits/285d60b4c40b1508fd321af6946c412ea8e7941d
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/op/opencloud/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 05124b06d79a..f801ff9a3935 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -91,6 +91,9 @@ buildGoModule (finalAttrs: {
     rm services/search/pkg/opensearch/*_test.go
   '';
 
+  # The activitylog tests start a local NATS server.
+  __darwinAllowLocalNetworking = true;
+
   env = {
     # avoids 'make generate' calling `git`, otherwise no-op
     STRING = finalAttrs.version;
