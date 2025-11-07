From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 19:17:16 +0000
Message-ID: <459543.patch.28a6d6b9b9fd@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543/commits/28a6d6b9b9fd42ccacf25bd780fcacba56467bd0
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 28de9c68110e..ca3b30c7c667 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -393,6 +393,10 @@ let
       isIbusEngine = bool;
       isGutenprint = bool;
 
+      # Can be a list of values in `lib.packageTypes`
+      # Or can be a list of attrs, where each key is an SBOM format name
+      packageType = listOf (attrsOf str);
+
       # Used for the original location of the maintainer and team attributes to assist with pings.
       maintainersPosition = any;
       teamsPosition = any;
