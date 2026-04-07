From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] github-runner: work around darwin testfailures by disabling sandbox
Date: Tue, 07 Apr 2026 09:59:27 +0000
Message-ID: <507557.patch.40231286069a@nixpkgs.nixlore.dev>
In-Reply-To: <507557@nixpkgs.nixlore.dev>
References: <507557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507557/commits/40231286069a964b48992b00f6293118d91a4aa6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The github-runner tests fail when executed in a sandbox, even with
`__darwinAllowLocalNetworking`.
While `sandbox = false` is still the default under darwin, `sandbox =
relaxed` becomes more popular. For that mode, `__noChroot` serves as a
marker to still disable the sandbox for that derivation.

(cherry picked from commit 012d0dcd6eaaecb93935c12173d1a90a9af593ce)
---
 pkgs/by-name/gi/github-runner/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 64a57c2fda43..c4450a453116 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -155,7 +155,9 @@ buildDotnetModule (finalAttrs: {
 
   doCheck = true;
 
+  # tests fail with sandboxing under darwin
   __darwinAllowLocalNetworking = true;
+  __noChroot = true;
 
   # Fully qualified name of disabled tests
   disabledTests = [
