From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mpdris2: make use of buildPythonApplication's wrapping
Date: Tue, 02 Sep 2025 06:55:00 +0000
Message-ID: <439442.patch.ac46d7278e60@nixpkgs.nixlore.dev>
In-Reply-To: <439442@nixpkgs.nixlore.dev>
References: <439442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439442/commits/ac46d7278e60b92d73455d4f2d9e9deb1ff1ada8
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

originally the executable was wrapped twice
---
 pkgs/by-name/mp/mpdris2/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mp/mpdris2/package.nix b/pkgs/by-name/mp/mpdris2/package.nix
index 05935093bfb1..74c2a0f3dcf5 100644
--- a/pkgs/by-name/mp/mpdris2/package.nix
+++ b/pkgs/by-name/mp/mpdris2/package.nix
@@ -47,6 +47,13 @@ python3.pkgs.buildPythonApplication rec {
     pygobject3
   ];
 
+  # Python builder already uses makeWrapper, so we disable the hook
+  # and add its args to the existing ones for Python:
+  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
   patches = [ ./fix-gettext-0.25.patch ];
 
   meta = with lib; {
