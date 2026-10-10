From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waagent: 2.15.0.1 -> 2.16.0.2
Date: Sat, 10 Oct 2026 16:31:40 +0000
Message-ID: <572542.patch.9931f45f9f49@nixpkgs.nixlore.dev>
In-Reply-To: <572542@nixpkgs.nixlore.dev>
References: <572542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572542/commits/9931f45f9f4907b31e5df71a35a12a8e0a573a5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Azure/WALinuxAgent/compare/v2.15.0.1...v2.16.0.2
Signed-off-by: Dan Xin <davinci42.cn@gmail.com>
(cherry picked from commit 27b415bf1383dab9355611eb8a9276a30af6fbcf)
---
 pkgs/by-name/wa/waagent/dont-configure-sshd.patch | 4 ++--
 pkgs/by-name/wa/waagent/package.nix               | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/waagent/dont-configure-sshd.patch b/pkgs/by-name/wa/waagent/dont-configure-sshd.patch
index 9068f4a3ddd3..1244e9fc2a9c 100644
--- a/pkgs/by-name/wa/waagent/dont-configure-sshd.patch
+++ b/pkgs/by-name/wa/waagent/dont-configure-sshd.patch
@@ -11,13 +11,13 @@ diff --git a/azurelinuxagent/pa/provision/default.py b/azurelinuxagent/pa/provis
 index 91fe04edab..48edf01490 100644
 --- a/azurelinuxagent/pa/provision/default.py
 +++ b/azurelinuxagent/pa/provision/default.py
-@@ -237,9 +237,6 @@ def config_user_account(self, ovfenv):
+@@ -238,9 +238,6 @@ def config_user_account(self, ovfenv):
          self.osutil.conf_sudoer(ovfenv.username,
                                  nopasswd=ovfenv.user_password is None)
  
 -        logger.info("Configure sshd")
 -        self.osutil.conf_sshd(ovfenv.disable_ssh_password_auth)
 -
+         self._download_ssh_keys_if_needed(ovfenv)
          self.deploy_ssh_pubkeys(ovfenv)
          self.deploy_ssh_keypairs(ovfenv)
- 
diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
index 9332b3d5c426..8f9a6df9d9e0 100644
--- a/pkgs/by-name/wa/waagent/package.nix
+++ b/pkgs/by-name/wa/waagent/package.nix
@@ -15,14 +15,14 @@ let
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "waagent";
-  version = "2.15.0.1";
+  version = "2.16.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "WALinuxAgent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P+jxn0W8LaTxDcvKlWjCK1Z9X1l/jf1s41bO9N34N0Q=";
+    hash = "sha256-fzApVEDuxpQOxOe2MvNvzzlJefpc+HZeXSZstWEC7i0=";
   };
   patches = [
     # Suppress the following error when waagent tries to configure sshd:
