From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] config: deprecate config.pulseaudio
Date: Sat, 10 Oct 2026 18:16:13 +0000
Message-ID: <572569.patch.7ef17f5fc200@nixpkgs.nixlore.dev>
In-Reply-To: <572569@nixpkgs.nixlore.dev>
References: <572569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572569/commits/7ef17f5fc200f8879c0b249f4c9dd94026bf6e9d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is already untyped and undocumented, so simply warn if it is
defined at all.
---
 pkgs/top-level/config.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4ac87eefe5cd..4fc6dea92528 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -538,7 +538,10 @@ in
           config.problems.matchers = [ { kind = "maintainerless"; handler = "warn"; } ];
 
         See this page for more details: https://nixos.org/manual/nixpkgs/unstable#sec-problems
-      '';
+      ''
+      ++ lib.optionals (config ? pulseaudio) [
+        "`config.pulseaudio` is deprecated, and no longer has an effect. Please remove it from your Nixpkgs configuration."
+      ];
 
     assertions =
       # Collect the assertions from the problems.matchers.* submodules, propagate them into here
