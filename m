From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk: segfault in ObjectSynchronizer::inflate
Date: Mon, 01 Jun 2026 19:04:32 +0000
Message-ID: <526834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526834
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When attempting to start Elasticsearch (also from nixpkgs), it crashes with a segmentation fault in libjvm.so at ObjectSynchronizer::inflate. Sometimes Elasticsearch will start and then this crash occurs later. 

### Steps to reproduce

Start elasticsearch, then maybe interact with it for a while. The crash isn't consistent, I suspect there's some sort of race condition triggering it. Running the integration tests for my internal application in parallel mode seems to trigger it pretty reliably, though.

### Expected behaviour

Don't crash.

### Screenshots

_No response_

### Relevant log output

```console
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007884bc7ee240, pid=564992, tid=567305
#
# JRE version: OpenJDK Runtime Environment (11.0.32) (build 11.0.32+0-adhoc..source)
# Java VM: OpenJDK 64-Bit Server VM (11.0.32+0-adhoc..source, mixed mode, tiered, compressed oops, concurrent mark sweep gc, linux-amd64)
# Problematic frame:
# V  [libjvm.so+0xdee240]  ObjectSynchronizer::inflate(Thread*, oopDesc*, ObjectSynchronizer::InflateCause)+0x320
#
# Core dump will be written. Default location: /home/gmacon3/.cache/direnv/layouts/27a828b79b61031c9c0652dd1dffd34fae114a55-apiary/elasticsearch/core
#
# An error report file with more information is saved as:
# logs/hs_err_pid564992.log
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
#
/nix/store/9m4qcr615f9b7jiqk8qq26ahxn2cw6iz-devshell-dir/bin/elasticsearch: line 4: 564992 Aborted                    (core dumped) /nix/store/6gaqljanf7v3acasxyb4acryvhi6ys5q-elasticsearch-startup
```

### Additional context

Project flake nixpkgs revision pin: b51242d7d43689db2f3be91bd05d5b24fbb469c4

java: /nix/store/gv19m5iyj9ib78rajgywqa83dnbzvix3-openjdk-headless-11.0.32+1/bin/java

It seems that the core file is too big to attach here, but I will preserve it and can provide it if it's helpful.

Because this fault is happening so deep in the JVM, I'm currently working under the assumption that this is an openjdk issue and not an elasticsearch issue, but I'm willing to have my mind changed about that if needed.

I wasn't observing this on 25.11.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-29-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gmacon3/.config/nix/nix.conf:/etc/xdg/xdg-ubuntu-xorg/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wlpcwrjl0nk9c648fw267bafiwh9sllq-lix-2.95.2/share`
 - nixpkgs: `/home/gmacon3/.nix-defexpr/50-home-manager/nixpkgs`

### Notify maintainers

@Infinidoge @FliegendeWurst @chayleaf @tomodachi94 @msgilligan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526834
