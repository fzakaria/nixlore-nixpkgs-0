From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: 3.6.2 -> 3.6.3
Date: Wed, 01 Apr 2026 01:32:01 +0000
Message-ID: <505519.patch.80ec4aacea46@nixpkgs.nixlore.dev>
In-Reply-To: <505519@nixpkgs.nixlore.dev>
References: <505519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505519/commits/80ec4aacea463572a3ed1ae3b979c6cbf3ec7698
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It includes a CVE fix for userspace conntrack (DPDK mode):
https://mail.openvswitch.org/pipermail/ovs-announce/2026-March/000393.html

Not-cherry-picked-because: master is on 3.7.0 already.
---
 pkgs/by-name/op/openvswitch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 8512cd67a5d1..9d0c3380dbba 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation rec {
   pname = if withDPDK then "openvswitch-dpdk" else "openvswitch";
-  version = "3.6.2";
+  version = "3.6.3";
 
   src = fetchFromGitHub {
     owner = "openvswitch";
     repo = "ovs";
     tag = "v${version}";
-    hash = "sha256-Pil7Iv7fvcOP3og2J7nEY1s7flgQ9SauiwSnH6O4vsU=";
+    hash = "sha256-ldIeHn0g37rmXKgLvZ7VQpgJPN0Ytj9DfP0b9pExS44=";
   };
 
   outputs = [
