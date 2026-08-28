From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/82] firefox-esr-140: mark as broken
Date: Fri, 28 Aug 2026 17:11:25 +0000
Message-ID: <557451.patch.8594a5e0d89f@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/8594a5e0d89f0c168872669ef00521b03f2912e1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344146962

Fixing that is a can of worms:

* There's a patch for the original compiler error[1], however the source
  hashes in the source-tree must be updated manually since that's a
  one-line JSON and that part of the patch doesn't apply.

* Only to discover that there's subsequent breakage.

Given that this is EOL by the end of month[2], fixing that doesn't seem
like well-invested time to me.

[1] https://bugzilla.mozilla.org/show_bug.cgi?id=2030493
[2] https://endoflife.date/firefox
---
 .../networking/browsers/firefox/packages/firefox-esr-140.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
index 3750111eba50..766225ea1da7 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
@@ -37,6 +37,7 @@ buildMozillaMach rec {
         spec = "firefox@${lib.removeSuffix "esr" version}";
       };
     };
+    broken = true; # doesn't build on glibc 2.44
   };
   tests = {
     inherit (nixosTests) firefox-esr-140;
