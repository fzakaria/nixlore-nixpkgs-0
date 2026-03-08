From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlive.withPackages: introduce withDocs, withSources attributes
Date: Sun, 08 Mar 2026 10:50:29 +0000
Message-ID: <497867.patch.3b84e5102b65@nixpkgs.nixlore.dev>
In-Reply-To: <497867@nixpkgs.nixlore.dev>
References: <497867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497867/commits/3b84e5102b654b784451e27864d1e3f320f5d0c2
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/texlive/build-tex-env.nix      | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 1de1afb649e0..9e1b7fb560bc 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -327,6 +327,20 @@ lib.fix (
           appliedArgs = if builtins.isFunction newArgs then newArgs args else newArgs;
         in
         self (args // { __fromCombineWrapper = false; } // appliedArgs);
+      withDocs = self (
+        args
+        // {
+          __fromCombineWrapper = false;
+          withDocs = true;
+        }
+      );
+      withSources = self (
+        args
+        // {
+          __fromCombineWrapper = false;
+          withSources = true;
+        }
+      );
       withPackages =
         reqs:
         self (
