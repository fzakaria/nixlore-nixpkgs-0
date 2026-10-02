From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] eternal-terminal: modernize
Date: Fri, 02 Oct 2026 14:05:30 +0000
Message-ID: <569461.patch.463f1f03632c@nixpkgs.nixlore.dev>
In-Reply-To: <569461@nixpkgs.nixlore.dev>
References: <569461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569461/commits/463f1f03632c1e449fd099aabdc715138ffeceb4
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable __structuredAttrs, strictDeps and separateDebugInfo.
---
 pkgs/by-name/et/eternal-terminal/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index 509c62ff497b..05eb4a319b52 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-uZnjtSubTljFlbIZEznfEmNRaUWsuZotRapn0wexkow=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+
   patches = [
     ./cmake-cxx-version.patch
     ./thread-pool-c++20-result-of.patch
