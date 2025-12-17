From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: fix biometrics
Date: Wed, 17 Dec 2025 21:54:01 +0000
Message-ID: <471821.patch.82a0366630f5@nixpkgs.nixlore.dev>
In-Reply-To: <471821@nixpkgs.nixlore.dev>
References: <471821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471821/commits/82a0366630f5fd0041aeb62c7ed344e0acada9d7
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #371479

I don't know how to generate patches

What i did :

```sh
git clone https://github.com/bitwarden/clients.git
```

The manually changed the source

```sh
git commit --all --message "WIP"
git format-patch -1
```

The copy / paste the content of the generated file to this one removing the extra lines before and after
---
 .../bi/bitwarden-desktop/dont-auto-setup-biometrics.patch   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/dont-auto-setup-biometrics.patch b/pkgs/by-name/bi/bitwarden-desktop/dont-auto-setup-biometrics.patch
index 4102caca56ae..2d55f1eaa0d4 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/dont-auto-setup-biometrics.patch
+++ b/pkgs/by-name/bi/bitwarden-desktop/dont-auto-setup-biometrics.patch
@@ -1,8 +1,8 @@
 diff --git a/apps/desktop/src/key-management/biometrics/os-biometrics-linux.service.ts b/apps/desktop/src/key-management/biometrics/os-biometrics-linux.service.ts
-index 791b4d6f88..dfee0bbf8d 100644
+index 400918a69b..3419acec31 100644
 --- a/apps/desktop/src/key-management/biometrics/os-biometrics-linux.service.ts
 +++ b/apps/desktop/src/key-management/biometrics/os-biometrics-linux.service.ts
-@@ -115,7 +115,7 @@ export default class OsBiometricsServiceLinux implements OsBiometricService {
+@@ -148,7 +148,7 @@ export default class OsBiometricsServiceLinux implements OsBiometricService {
      // The user needs to manually set up the polkit policy outside of the sandbox
      // since we allow access to polkit via dbus for the sandboxed clients, the authentication works from
      // the sandbox, once the policy is set up outside of the sandbox.
@@ -10,4 +10,4 @@ index 791b4d6f88..dfee0bbf8d 100644
 +    return false;
    }
  
-   async osBiometricsSetup(): Promise<void> {
+   async runSetup(): Promise<void> {
