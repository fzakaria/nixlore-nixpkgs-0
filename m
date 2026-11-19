From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-release-cli: mark for removal in 27.05
Date: Thu, 19 Nov 2026 20:21:18 +0000
Message-ID: <590579.patch.fc6f58b048fe@nixpkgs.nixlore.dev>
In-Reply-To: <590579@nixpkgs.nixlore.dev>
References: <590579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590579/commits/fc6f58b048fe3115eb5f39d0abcea5c10cc31403
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream release-cli project is deprecated in favour of the GitLab CLI
(`glab`) and has seen no release since v0.24.0 (2025-06-02), nor any
commit. Upstream's own project description now says "Deprecated, use the
GitLab CLI instead".

It already does not build cleanly, requiring patches to keep it going with
Nixpkgs' toolchain: https://github.com/NixOS/nixpkgs/pull/590577

Flag the package with a `removal` problem so users get a warning pointing
at `glab`, and schedule removal in 27.05.

Assisted-by: DeepSeek 4.1 Flash on Neuralwatt
---
 doc/release-notes/rl-2611.section.md           | 2 ++
 pkgs/by-name/gi/gitlab-release-cli/package.nix | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 23571f5fa9a8..1d8cb87e2043 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -174,6 +174,8 @@
 
 - `minio-client` is no longer maintained and scheduled for removal in 27.05.
 
+- `gitlab-release-cli` is deprecated upstream in favor of the GitLab CLI and scheduled for removal in 27.05. Use `glab` instead.
+
 - `forgejo` has been updated to major version 17, which includes breaking changes. See the [upstream release notes](https://forgejo.org/2026-10-release-v17-0/#breaking-changes) for more details.
 
 - `vinyl-cache` has been updated from 9.0.x to 9.1.x. See the project's [update instructions](https://vinyl-cache.org/docs/9.1/whats-new/upgrading-9.1.html) for the few breaking changes it entails.
diff --git a/pkgs/by-name/gi/gitlab-release-cli/package.nix b/pkgs/by-name/gi/gitlab-release-cli/package.nix
index 0158f6b25078..c5e2ba5492c5 100644
--- a/pkgs/by-name/gi/gitlab-release-cli/package.nix
+++ b/pkgs/by-name/gi/gitlab-release-cli/package.nix
@@ -29,5 +29,9 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kilimnik ];
     mainProgram = "release-cli";
+    problems.removal = {
+      message = "`gitlab-release-cli` is deprecated upstream and will be removed from Nixpkgs 27.05. Please switch to `glab`.";
+      urls = [ "https://gitlab.com/gitlab-org/cli" ];
+    };
   };
 })
