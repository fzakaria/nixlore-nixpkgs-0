From: "Marvin Preuss" <marvin@xsteadfastx.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-slack: 26.07 -> 26.09.1
Date: Fri, 25 Sep 2026 07:20:11 +0000
Message-ID: <566738.patch.0cd79d4a1e24@nixpkgs.nixlore.dev>
In-Reply-To: <566738@nixpkgs.nixlore.dev>
References: <566738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566738/commits/0cd79d4a1e2488c38fa8187961605e2bbe147fe1
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The message mention tests panic on a nil user login in the test context.
They've been broken upstream since 26.08 — CI runs staticcheck, not go
test.

Fix the changelog URL while here: tags are v0.XXXX.Y, so v26.09.1 never
resolved.
---
 pkgs/by-name/ma/mautrix-slack/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index 4a678bc4e146..4937865be384 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -14,21 +14,27 @@
 }:
 buildGoModule rec {
   pname = "mautrix-slack";
-  version = "26.07";
-  tag = "v0.2607.0";
+  version = "26.09.1";
+  tag = "v0.2609.1";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "slack";
     inherit tag;
-    hash = "sha256-ccUw9yspgZp4EUkv5WDBt4mAE1bez7iuPQ1CofjxjDw=";
+    hash = "sha256-zaAuRPgrTTdT/nEGN3ULsBqpFPE7iJKFYOB20mXqXUs=";
   };
 
-  vendorHash = "sha256-Q0KQ+azkJq5+qJiY4cgTObpJZa7uWOBZ3BNZnJOQ4TE=";
+  vendorHash = "sha256-HgS1dLhMui1Eq4K0KIMajq3cVrNj0Pq4ss6cSRE9V7E=";
 
   buildInputs = lib.optional (!withGoolm) olm;
   tags = lib.optional withGoolm "goolm";
 
+  # These tests call slackBlocksToMatrix with a context that has no user login,
+  # but GetMentionedMessageURL unconditionally type-asserts it from the context.
+  # Upstream's CI never runs `go test`, so the test remains broken.
+  # https://github.com/mautrix/slack/blob/v0.2609.1/pkg/msgconv/blocks_test.go#L98
+  checkFlags = [ "-skip=TestSlackBlocksToMatrixMessageMention" ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
@@ -44,7 +50,7 @@ buildGoModule rec {
   meta = {
     description = "Matrix-Slack puppeting bridge";
     homepage = "https://github.com/mautrix/slack";
-    changelog = "https://github.com/mautrix/slack/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/mautrix/slack/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ BonusPlay ];
     mainProgram = "mautrix-slack";
