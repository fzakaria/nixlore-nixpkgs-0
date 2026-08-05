From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.streamlit-notify: migrate to finalAttrs
Date: Wed, 05 Aug 2026 02:38:11 +0000
Message-ID: <549375.patch.7248a15a2b1e@nixpkgs.nixlore.dev>
In-Reply-To: <549375@nixpkgs.nixlore.dev>
References: <549375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549375/commits/7248a15a2b1e0540a2cad23a76b7ebbcc9d9fa81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/streamlit-notify/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/streamlit-notify/default.nix b/pkgs/development/python-modules/streamlit-notify/default.nix
index 36f2fc4e87d8..5041f6ca377f 100644
--- a/pkgs/development/python-modules/streamlit-notify/default.nix
+++ b/pkgs/development/python-modules/streamlit-notify/default.nix
@@ -8,7 +8,7 @@
   streamlit,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "streamlit-notify";
   version = "0.3.1";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pgarrett-scripps";
     repo = "Streamlit_Notify";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-MI+8fh7aKk7kOVxq3677cVWsiMmE0NSXWukN+Bc0noM=";
   };
 
@@ -39,8 +39,8 @@ buildPythonPackage rec {
   meta = {
     description = "Queues and displays Streamlit Status Elements notifications";
     homepage = "https://github.com/pgarrett-scripps/Streamlit_Notify";
-    changelog = "https://github.com/pgarrett-scripps/Streamlit_Notify/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/pgarrett-scripps/Streamlit_Notify/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
