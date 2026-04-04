From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: reference test options & explain runNixOSTest pkgs re-use
Date: Sat, 04 Apr 2026 11:41:10 +0000
Message-ID: <506580.patch.ea709c6b343e@nixpkgs.nixlore.dev>
In-Reply-To: <506580@nixpkgs.nixlore.dev>
References: <506580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506580/commits/ea709c6b343e10f758fa0c4617f7c9965cced777
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- for making the "Test Options Reference" more visible & noticable, esp.
  for people who "just" want to look into what runNixOSTest accepts
- pkgs re-use indications because it may affect people migrating from
  nixosTest to runNixOSTest when using overlays in their nixos-modules
---
 nixos/doc/manual/development/writing-nixos-tests.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 7e7414bd61a9..eda4314b87ee 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -43,6 +43,8 @@ We refer to the whole test above as a test module, whereas the values
 in [`nodes.<name>`](#test-opt-nodes) and [`containers.<name>`](#test-opt-containers)
 are NixOS modules themselves.
 
+All test options are listed in [](#sec-test-options-reference).
+
 The option [`testScript`](#test-opt-testScript) is a piece of Python code that executes the
 test (described [below](#ssec-test-script)). During the test, it will start one or more
 virtual machines and/or `systemd-nspawn` containers, the configuration of which is described by
@@ -109,6 +111,8 @@ pkgs.testers.runNixOSTest {
 ```
 
 `runNixOSTest` returns a derivation that runs the test.
+It accepts a test module with [these options](#sec-test-options-reference) available.
+It defaults to re-using `pkgs` for the [`hostPkgs`](#test-opt-hostPkgs) & [`node.pkgs`](#test-opt-node.pkgs) options.
 
 ## Test machines {#ssec-nixos-test-machines}
 
