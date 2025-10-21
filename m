From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doc/rl-25.11: Changing `meta.mainProgram` influences package rebuilds
Date: Tue, 21 Oct 2025 15:00:12 +0000
Message-ID: <454228.patch.6cd9783fb265@nixpkgs.nixlore.dev>
In-Reply-To: <454228@nixpkgs.nixlore.dev>
References: <454228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454228/commits/6cd9783fb265f559b021fffe032551d842b60435
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98380fcfe11be39ca8c92b0b913309d2ecf4a764)
---
 doc/release-notes/rl-2511.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 95a1b1712f6b..f0305e87860d 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -17,6 +17,11 @@
 
 - Create the first release note entry in this section!
 
+- `meta.mainProgram`: Changing this `meta` entry can lead to a package rebuild due to being used to determine the `NIX_MAIN_PROGRAM` environment variable.
+
+- `versionCheckHook`: Packages that previously relied solely on `pname` to locate the program used to version check, but have a differing `meta.mainProgram` entry, might now fail.
+
+
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
