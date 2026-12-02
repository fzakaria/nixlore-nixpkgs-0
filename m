From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: backport fix for CVE-2026-138386
Date: Wed, 02 Dec 2026 06:15:51 +0000
Message-ID: <596444.patch.b65023077fe7@nixpkgs.nixlore.dev>
In-Reply-To: <596444@nixpkgs.nixlore.dev>
References: <596444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596444/commits/b65023077fe7bae4fe3c22b9047f5d5401e166e9
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport Aider-AI/aider#5957 so EOF and empty input cannot authorize model-suggested shell commands. Default to declining file creation and edits to files outside the chat as well.

Fixes #596269.

Assisted-by: Claude-Code:GPT-6.2
Assisted-by: Claude-Code:GLM-5.4
---
 pkgs/by-name/ai/aider-chat/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index e22ce009e76b..1431405aaf55 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -177,6 +177,13 @@ let
       # Map newer litellm exceptions so test_litellm_exceptions (_load(strict=True)) passes;
       # upstream tracks a non-strict fallback in https://github.com/Aider-AI/aider/pull/5945
       ./add-litellm-exceptions.patch
+
+      # https://github.com/Aider-AI/aider/pull/5957
+      (fetchpatch {
+        name = "CVE-2026-138386.patch";
+        url = "https://github.com/Aider-AI/aider/commit/c46d68f03f46e910eca71ba8d52a38a6a722fdb7.patch";
+        hash = "sha256-jZZTb3XKn1rtEtDyPG6VYeQPbz0DL9geRTvAvcTFVhY=";
+      })
     ];
 
     disabledTestPaths = [
