From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgsUnfree: add to docs and release notes
Date: Tue, 19 Aug 2025 19:43:51 +0000
Message-ID: <435082.patch.3f2b2665c9d7@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082/commits/3f2b2665c9d7de65f58976b2f8f9b636706fd23f
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 2 ++
 doc/using/configuration.chapter.md   | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index a3a411a52d2b..65d6568d9785 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -100,6 +100,8 @@
 
 - New hardening flags, `strictflexarrays1` and `strictflexarrays3` were made available, corresponding to the gcc/clang options `-fstrict-flex-arrays=1` and `-fstrict-flex-arrays=3` respectively.
 
+- New package set variant `pkgsUnfree` has the same effect as using `config.allowUnfree = true;`, allowing for pure evaluation of unfree packages, for example: `pkgsUnfree.hello-unfree`.
+
 - `gramps` has been updated to 6.0.0
   Upstream recommends [backing up your Family Trees](https://gramps-project.org/wiki/index.php/Gramps_6.0_Wiki_Manual_-_Manage_Family_Trees#Backing_up_a_Family_Tree) before upgrading.
 
diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 94dd11d5c7d9..3965bd556d7c 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -128,6 +128,12 @@ There are several ways to tweak how Nix handles a package which has been marked
 
 A complete list of licenses can be found in the file `lib/licenses.nix` of the nixpkgs tree.
 
+-   Use the `pkgsUnfree` variant:
+
+    ```ShellSession
+    $ nix-build -A pkgsUnfree.hello-unfree
+    ```
+
 ## Installing insecure packages {#sec-allow-insecure}
 
 There are several ways to tweak how Nix handles a package which has been marked as insecure.
