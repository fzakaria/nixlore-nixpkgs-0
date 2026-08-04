From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-random-user-agent: patch version
Date: Tue, 04 Aug 2026 15:57:40 +0000
Message-ID: <549187.patch.f94bb419be88@nixpkgs.nixlore.dev>
In-Reply-To: <549187@nixpkgs.nixlore.dev>
References: <549187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549187/commits/f94bb419be881efb5b00c47d1e5573b5d8694a63
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/requests-random-user-agent/default.nix    | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/requests-random-user-agent/default.nix b/pkgs/development/python-modules/requests-random-user-agent/default.nix
index 5f7ed47ddc93..b46e241d6031 100644
--- a/pkgs/development/python-modules/requests-random-user-agent/default.nix
+++ b/pkgs/development/python-modules/requests-random-user-agent/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-El/aibqEyx5diVTOe/4PEFB7KRfKqUJGPar6j6hZyIc=";
   };
 
+  postPatch = ''
+    substituteInPlace requests_random_user_agent/__init__.py \
+      --replace-fail '__version__ = "2023.10.25"' '__version__ = "${finalAttrs.version}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ requests ];
