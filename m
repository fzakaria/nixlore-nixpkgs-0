From: "Brian Olsen" <brian@maven-group.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replace-workspace-values.py: Fix missing write trigger
Date: Fri, 18 Jul 2025 13:58:00 +0000
Message-ID: <426393.patch.66c22929ea8d@nixpkgs.nixlore.dev>
In-Reply-To: <426393@nixpkgs.nixlore.dev>
References: <426393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426393/commits/66c22929ea8d2bda5b083bbaf75f8c6cae8946f2
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When only the lints section had workspace reference replace-workspace-values.py
would not modify Cargo.toml due to missing assignment to `changed` variable.
---
 pkgs/build-support/rust/replace-workspace-values.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
index 426d1b961296..708ce14a7e8f 100644
--- a/pkgs/build-support/rust/replace-workspace-values.py
+++ b/pkgs/build-support/rust/replace-workspace-values.py
@@ -123,6 +123,7 @@ def main() -> None:
         and crate_manifest["lints"]["workspace"] is True
     ):
         crate_manifest["lints"] = workspace_manifest["lints"]
+        changed = True
 
     if not changed:
         return
