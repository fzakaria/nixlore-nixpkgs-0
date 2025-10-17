From: "Naga Praneeth" <nagapraneethkandikandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 17:12:59 +0000
Message-ID: <452990.patch.2329cce87dcc@nixpkgs.nixlore.dev>
In-Reply-To: <452990@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990/commits/2329cce87dcc11426a6c3b358c1ace995d1976ed
X-GitHub-Login: nagapraneethk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package was abandoned upstream in 2018 with version 1.0.1 being the
final release. No version 1.0.2 exists on PyPI, making unpinning
impossible.

The only reverse dependency (conkeyscan) has been patched in the
previous commit to use fake-useragent instead.

Part of #410837.
---
 .../random-user-agent/default.nix             | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/random-user-agent/default.nix

diff --git a/pkgs/development/python-modules/random-user-agent/default.nix b/pkgs/development/python-modules/random-user-agent/default.nix
deleted file mode 100644
index ea7ce11de50b..000000000000
--- a/pkgs/development/python-modules/random-user-agent/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pythonOlder,
-}:
-
-buildPythonPackage {
-  pname = "random-user-agent";
-  version = "1.0.1-unstable-2018-12-26";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "Luqman-Ud-Din";
-    repo = "random_user_agent";
-    rev = "9547a1d93558c5838f734357c695fee92be905f7";
-    hash = "sha256-BkMx7N8O9I4rD8lvpoyXTZbZDsoozIpYUQh+zkLQ7Uc=";
-  };
-
-  build-system = [ setuptools ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "random_user_agent" ];
-
-  meta = with lib; {
-    description = "Module to get list of user agents based on filters";
-    homepage = "https://github.com/Luqman-Ud-Din/random_user_agent";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cd0f080d77a3..9910e7e78a1f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -717,6 +717,7 @@ mapAliases ({
   radian = throw "radian has been promoted to a top-level attribute name: `pkgs.radian`"; # added 2025-05-02
   radicale_infcloud = radicale-infcloud; # added 2024-01-07
   radio_beam = radio-beam; # added 2023-11-04
+  random-user-agent = throw "random-user-agent has been removed as it was abandoned upstream in 2018; use fake-useragent instead"; # Added 2025-10-17
   ratelimiter = throw "ratelimiter has been removed, since it is unmaintained and broken"; # added 2023-10-21
   rauth = throw "rauth has beed removed, since it is unmaintained upstream"; # added 2024-07-27
   rdflib-jsonld = throw "rdflib-jsonld is not compatible with rdflib 6"; # added 2021-11-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e3aefcf48cf..579464625d2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15658,8 +15658,6 @@ self: super: with self; {
 
   ramlfications = callPackage ../development/python-modules/ramlfications { };
 
-  random-user-agent = callPackage ../development/python-modules/random-user-agent { };
-
   random2 = callPackage ../development/python-modules/random2 { };
 
   randomfiletree = callPackage ../development/python-modules/randomfiletree { };
