From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] world-wall-clock: relax `urwid` to fix build
Date: Mon, 20 Oct 2025 19:40:58 +0000
Message-ID: <453964.patch.26a8ba8c641d@nixpkgs.nixlore.dev>
In-Reply-To: <453964@nixpkgs.nixlore.dev>
References: <453964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453964/commits/26a8ba8c641d94d0350e9916d791146a3c40ac9d
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/world-wall-clock/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wo/world-wall-clock/package.nix b/pkgs/by-name/wo/world-wall-clock/package.nix
index b39a7843caec..935bf4330721 100644
--- a/pkgs/by-name/wo/world-wall-clock/package.nix
+++ b/pkgs/by-name/wo/world-wall-clock/package.nix
@@ -24,6 +24,10 @@ python3.pkgs.buildPythonApplication rec {
     xdg-base-dirs
   ];
 
+  pythonRelaxDeps = [
+    "urwid"
+  ];
+
   nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
   enabledTestPaths = [ "tests/*" ];
