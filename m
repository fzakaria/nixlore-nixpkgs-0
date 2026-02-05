From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.home-assistant-chip-core: remove ecdsa dependency
Date: Thu, 05 Feb 2026 01:24:29 +0000
Message-ID: <487095.patch.ace60e4a9341@nixpkgs.nixlore.dev>
In-Reply-To: <487095@nixpkgs.nixlore.dev>
References: <487095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487095/commits/ace60e4a9341612434578f4fd462be2234a67337
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixpkgs ecdsa is marked vulnerable because the upstream author
declared the library to be a testing and teaching tool and not fit for
production usage.

In project-chip ecdsa is only used for testing purposes, so it is
apparently safe to remove.
---
 .../python-modules/home-assistant-chip-core/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/home-assistant-chip-core/default.nix b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
index 2cf2b5602511..24932e6b44e7 100644
--- a/pkgs/development/python-modules/home-assistant-chip-core/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
@@ -42,6 +42,9 @@ buildPythonPackage rec {
   ]
   ++ home-assistant-chip-wheels.propagatedBuildInputs;
 
+  # only used for testing purposes, unsafe to use in production
+  pythonRemoveDeps = [ "ecdsa" ];
+
   pythonNamespaces = [
     "chip"
     "chip.clusters"
