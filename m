From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrapFirefox: add wrapped executable in $out/bin on macOS
Date: Wed, 08 Jul 2026 04:59:17 +0000
Message-ID: <539466.patch.663e525a4e9d@nixpkgs.nixlore.dev>
In-Reply-To: <539466@nixpkgs.nixlore.dev>
References: <539466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539466/commits/663e525a4e9d6a97767c5b1c57e69c5f9ebf08aa
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 149a3f13e54d..baa8f3f93ddf 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -581,6 +581,10 @@ let
           #   END EXTRA PREF CHANGES  #
           #                           #
           #############################
+        ''
+        + lib.optionalString isDarwin ''
+          mkdir -p "$out/bin"
+          makeWrapper "$out/${executablePath}" "$out/bin/${launcherName}"
         '';
 
       preferLocalBuild = true;
