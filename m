From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromSourcehut: allow passthru args
Date: Tue, 09 Sep 2025 14:25:34 +0000
Message-ID: <441478.patch.b80554483b28@nixpkgs.nixlore.dev>
In-Reply-To: <441478@nixpkgs.nixlore.dev>
References: <441478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441478/commits/b80554483b281d4f93e32507fc07fade7755ae14
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchsourcehut/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchsourcehut/default.nix b/pkgs/build-support/fetchsourcehut/default.nix
index 1b4a18a8837f..f22746a64f74 100644
--- a/pkgs/build-support/fetchsourcehut/default.nix
+++ b/pkgs/build-support/fetchsourcehut/default.nix
@@ -82,7 +82,7 @@ makeOverridable (
           postFetch = optionalString (vc == "hg") ''
             rm -f "$out/.hg_archival.txt"
           ''; # impure file; see #12002
-          passthru = {
+          passthru = (args.passthru or { }) // {
             gitRepoUrl = urlFor "git";
           };
         };
