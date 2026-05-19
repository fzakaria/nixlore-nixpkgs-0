From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.donut-shellcode: clear executable-stack flag
Date: Tue, 19 May 2026 08:32:06 +0000
Message-ID: <521863.patch.bc1e3b078bc2@nixpkgs.nixlore.dev>
In-Reply-To: <521863@nixpkgs.nixlore.dev>
References: <521863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521863/commits/bc1e3b078bc28b68a51b4c863152e241a7c8e470
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/donut-shellcode/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/donut-shellcode/default.nix b/pkgs/development/python-modules/donut-shellcode/default.nix
index 42be76fc8c3f..118ffa80a5b2 100644
--- a/pkgs/development/python-modules/donut-shellcode/default.nix
+++ b/pkgs/development/python-modules/donut-shellcode/default.nix
@@ -17,6 +17,9 @@ buildPythonPackage rec {
     hash = "sha256-gKa7ngq2+r4EYRdwH9AWnJodJjCdppzKch4Ve/4ZPhk=";
   };
 
+  # aplib64.a objects lack .note.GNU-stack; linker marks .so executable-stack, breaking dlopen.
+  env.NIX_LDFLAGS = "-z,noexecstack";
+
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "donut" ];
