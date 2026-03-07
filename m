From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calendar-cli: fix build on darwin
Date: Sat, 07 Mar 2026 13:37:29 +0000
Message-ID: <497560.patch.811cc3ff7992@nixpkgs.nixlore.dev>
In-Reply-To: <497560@nixpkgs.nixlore.dev>
References: <497560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497560/commits/811cc3ff7992631b11da7a161c5d247e22e6a38a
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calendar-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/calendar-cli/package.nix b/pkgs/by-name/ca/calendar-cli/package.nix
index 310aa702f60c..fde8e3cbe7be 100644
--- a/pkgs/by-name/ca/calendar-cli/package.nix
+++ b/pkgs/by-name/ca/calendar-cli/package.nix
@@ -28,6 +28,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       --replace-fail "../bin/calendar-cli" "$out/bin/calendar-cli"
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   build-system = with python3.pkgs; [
     setuptools
   ];
