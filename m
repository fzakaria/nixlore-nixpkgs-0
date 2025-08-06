From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/75] python3Packages.home-assistant-bluetooth: disable tests
Date: Wed, 06 Aug 2025 20:29:30 +0000
Message-ID: <431577.patch.e60c1c31df13@nixpkgs.nixlore.dev>
In-Reply-To: <431577@nixpkgs.nixlore.dev>
References: <431577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431577/commits/e60c1c31df130375c3b6b4796e9dd7f921b22f8c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken with habluetooth since the 4.0.2 update.
---
 .../python-modules/home-assistant-bluetooth/default.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/home-assistant-bluetooth/default.nix b/pkgs/development/python-modules/home-assistant-bluetooth/default.nix
index b11ccf9e991b..dfa41a0bfedf 100644
--- a/pkgs/development/python-modules/home-assistant-bluetooth/default.nix
+++ b/pkgs/development/python-modules/home-assistant-bluetooth/default.nix
@@ -48,6 +48,8 @@ buildPythonPackage rec {
 
   dependencies = [ habluetooth ];
 
+  doCheck = false; # broken with habluetooth>=4.0
+
   nativeCheckInputs = [
     bleak
     pytest-cov-stub
