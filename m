From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jetbrains.jdk
Date: Tue, 15 Jul 2025 08:24:44 +0000
Message-ID: <425328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425328
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```bash
nix build "github:NixOS/nixpkgs/a421ac6595024edcfbb1ef950a3712b89161c359#jetbrains.jdk"
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

n/a

### Relevant log output

```console
+ source jb/project/tools/common/scripts/common.sh
++ set -euo pipefail
++ set -x
++ DISABLE_WARNINGS_AS_ERRORS=
++ getopts ':iw?' o
++ shift 0
++ [[ 2 -lt 2 ]]
++ build_number=895.109
++ bundle_type=jcef
++ architecture=x64
++ check_bundle_type_maketest
++ '[' f == t ']'
++ do_maketest=0
++ tag_prefix=jbr-
++ OPENJDK_TAG=jbr-21.0.6+7
+++ getVersionProp DEFAULT_VERSION_FEATURE
+++ grep '^DEFAULT_VERSION_FEATURE' make/conf/version-numbers.conf
+++ cut -d= -f2
++ VERSION_FEATURE=21
+++ getVersionProp DEFAULT_VERSION_INTERIM
+++ grep '^DEFAULT_VERSION_INTERIM' make/conf/version-numbers.conf
+++ cut -d= -f2
++ VERSION_INTERIM=0
+++ getVersionProp DEFAULT_VERSION_UPDATE
+++ grep '^DEFAULT_VERSION_UPDATE' make/conf/version-numbers.conf
+++ cut -d= -f2
++ VERSION_UPDATE=6
+++ getVersionProp DEFAULT_VERSION_PATCH
+++ grep '^DEFAULT_VERSION_PATCH' make/conf/version-numbers.conf
+++ cut -d= -f2
++ VERSION_PATCH=0
++ [[ 6 = 0 ]]
++ JBSDK_VERSION=21.0.6
++ [[ 0 = 0 ]]
++ echo '##teamcity[setParameter name='\''env.JBSDK_VERSION'\'' value='\''21.0.6'\'']'
##teamcity[setParameter name='env.JBSDK_VERSION' value='21.0.6']
+++ echo jbr-21.0.6+7
+++ awk -F '-|[+]' '{print $3}'
++ JDK_BUILD_NUMBER=7
++ '[' -z 7 ']'
++ echo '##teamcity[setParameter name='\''env.JDK_UPDATE_NUMBER'\'' value='\''7'\'']'
##teamcity[setParameter name='env.JDK_UPDATE_NUMBER' value='7']
++ VENDOR_NAME='JetBrains s.r.o.'
++ VENDOR_VERSION_STRING=JBR-21.0.6+7-895.109
++ '[' -z jcef ']'
++ VENDOR_VERSION_STRING=JBR-21.0.6+7-895.109-jcef
++ do_reset_changes=0
++ do_reset_dcevm=0
++ HEAD_REVISION=0
++ STATIC_CONF_ARGS=
++ common_conf_props_file=jb/project/tools/common/static_conf_args.txt
++ [[ -f jb/project/tools/common/static_conf_args.txt ]]
++ STATIC_CONF_ARGS=--with-vendor-vm-bug-url=https://youtrack.jetbrains.com/issues/JBR
+++ uname -s
++ OS_NAME=Linux
++ TZ=UTC
++ export TZ
++ COPYRIGHT_YEAR=
++ BUILD_TIME=
++ TOUCH_TIME=
++ REPRODUCIBLE_TAR_OPTS=
++ case "$OS_NAME" in
+++ date --utc --date=@1726275531 +%Y
++ COPYRIGHT_YEAR=2024
+++ date --utc --date=@1726275531 +%F
++ BUILD_TIME=2024-09-14
++ REPRODUCIBLE_TAR_OPTS='--mtime=@1726275531 --owner=0 --group=0 --numeric-owner --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime'
++ WITH_ZIPPED_NATIVE_DEBUG_SYMBOLS=--with-native-debug-symbols=zipped
++ '[' jcef == nomodft ']'
++ WITH_BUNDLED_FREETYPE=
++ '[' jcef == vk ']'
++ WITH_VULKAN=
++ REPRODUCIBLE_BUILD_OPTS='--with-source-date=1726275531
  --with-hotspot-build-time=2024-09-14
  --with-copyright-year=2024
  --disable-absolute-paths-in-output
  --with-build-user=builduser'
+ JCEF_PATH=./jcef_linux_x64
+ WITH_DEBUG_LEVEL=--with-debug-level=release
+ RELEASE_NAME=linux-x86_64-server-release
+ jbr_name_postfix=
+ case "$bundle_type" in
+ do_reset_changes=1
+ jbr_name_postfix=_jcef
+ do_maketest=1
+ '[' -z '' ']'
+ do_configure
+ is_musl
++ ldd /bin/ls
++ grep musl
++ head -1
++ cut -d ' ' -f1
ldd: /bin/ls: $No such file or directory
+ libc=
+ '[' -z ']'
+ return 1
+ LINUX_TARGET='      --build=x86_64-unknown-linux-gnu       --openjdk-target=x86_64-unknown-linux-gnu'
./jb/project/tools/linux/scripts/mkimages_x64.sh: line 35: BOOT_JDK: unbound variable
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@edwtjo @aoli-al

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425328
