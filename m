From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drupal: passthru.updateScript fails
Date: Fri, 08 Aug 2025 23:02:06 +0000
Message-ID: <432120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432120
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The `passthru.updateScript` script on the Drupal package has been causing the @r-ryantm bot to fail during the upgrade process.

Here are some [recent logs](https://nixpkgs-update-logs.nix-community.org/drupal/2025-07-31.log) illustrating a failure.

From what I can tell, there are two issues.

First, the `vendorHash` attribute isn't getting updated. That work is somewhat outside of the scope of `nixpkgs`, and I've filed an issue (https://github.com/nix-community/nixpkgs-update/issues/483) in nixpkgs-updates that requests some new update handling for the `php.buildComposerProject` builders.

This work will probably need to be completed before we can properly resolve this issue.

Second, it looks like there are some non 0 exit codes at the end of the logs

``` 
No auto update branch exists
Received ExitFailure 1 when running
Raw command: nix-build --option sandbox true --arg config "{ allowBroken = true; allowUnfree = true; allowAliases = false; }" --arg overlays "[ ]" -A drupal
Received ExitFailure 1 when running
Raw command: nix --extra-experimental-features nix-command log -f . drupal
Standard output:

error: build log of 'drupal' is not available
```

It would be worth investigating these against other logs to figure out what is happening. The [nixpkgs-updates developer FAQ](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq) could be helpful.

### Steps to reproduce

Review the logs located at https://nixpkgs-update-logs.nix-community.org/drupal.



### Expected behaviour

The auto update script should succeed and create a new PR when finished.

### Screenshots

_No response_

### Relevant log output

```console
drupal 0 -> 1
attrpath: drupal
Checking auto update branch...
[version] 
[version] generic version rewriter does not support multiple hashes
[rustCrateVersion] 
[rustCrateVersion] No cargoSha256 or cargoHash found
[golangModuleVersion] 
[golangModuleVersion] Not a buildGoModule package with vendorSha256 or vendorHash
[npmDepsVersion] 
[npmDepsVersion] No npmDepsHash
[updateScript] 
[updateScript] Success
[updateScript] these 2 derivations will be built:
  /nix/store/wzcn5yz6bzy8dxgqx1bc62nfdksdhgrz-update.sh.drv
  /nix/store/93s2257am344irwj8gf51n6bzkyw65gd-packages.json.drv
building '/nix/store/wzcn5yz6bzy8dxgqx1bc62nfdksdhgrz-update.sh.drv'...
building '/nix/store/93s2257am344irwj8gf51n6bzkyw65gd-packages.json.drv'...

Going to be running update for following packages:
 - drupal-11.2.1

Press Enter key to continue...
Running update for:
Enqueuing group of 1 packages
 - drupal-11.2.1: UPDATING ...
 - drupal-11.2.1: DONE.

Packages updated!

Diff after rewrites:
diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index 03e532bcd82c..5e23c1dd061f 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -8,14 +8,14 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "drupal";
-  version = "11.2.1";
+  version = "11.2.2";
 
   src = fetchFromGitLab {
     domain = "git.drupalcode.org";
     owner = "project";
     repo = "drupal";
     tag = finalAttrs.version;
-    hash = "sha256-GlQvgI3dmRSHtNky0ZL4Y4VWIaUrO+EjPwnkkF9DJDQ=";
+    hash = "sha256-fXpo3r5O7WXc9noqiMo2O83MAdNkHcmygQb6MZiJ6+c=";
   };
 
   vendorHash = "sha256-2XqYxuIlnXzyvOYtY67H1hOuuFjApi0H5VV74j/RJzI=";

No auto update branch exists
Received ExitFailure 1 when running
Raw command: nix-build --option sandbox true --arg config "{ allowBroken = true; allowUnfree = true; allowAliases = false; }" --arg overlays "[ ]" -A drupal
Received ExitFailure 1 when running
Raw command: nix --extra-experimental-features nix-command log -f . drupal
Standard output:

error: build log of 'drupal' is not available
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250723.fc02ee7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/jacqyqisdslxrz4f5jkkpddlqfp8az4z-nixpkgs/nixpkgs`

### Notify maintainers

@OulipianSummer 
@drupol 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432120
