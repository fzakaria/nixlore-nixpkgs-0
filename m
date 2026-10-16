From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thunderbird: disable nixpkgs-update for wrapper
Date: Fri, 16 Oct 2026 03:16:35 +0000
Message-ID: <574687.patch.556ae3c2b09f@nixpkgs.nixlore.dev>
In-Reply-To: <574687@nixpkgs.nixlore.dev>
References: <574687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574687/commits/556ae3c2b09f5b31a43422690d17657e73202682
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bumps are done on -unwrapped.
---
 .../networking/mailreaders/thunderbird/wrapper.nix            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
index 6ecddebe7845..44f43d6ecca3 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
@@ -1,3 +1,4 @@
+# nixpkgs-update: no auto update
 {
   lib,
   wrapFirefox,
@@ -16,6 +17,9 @@ browser: args:
 
 .overrideAttrs
   (old: {
+    # Keep update tools from treating the wrapper as the source package.
+    pos = __curPos;
+
     # Thunderbird's native GPG support does not yet support smartcards.
     # The official upstream recommendation is to configure fall back to gnupg
     # using the Thunderbird config `mail.openpgp.allow_external_gnupg`
