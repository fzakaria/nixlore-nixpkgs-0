From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Sat, 20 Dec 2025 11:02:55 +0000
Message-ID: <441161.c3677732548@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3677732548
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're missing
```diff
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -101 +101,2 @@ rec {
-        (onFullSupported "nixos.tests.gitlab")
+        (onFullSupported "nixos.tests.gitlab.gitlab")
+        (onFullSupported "nixos.tests.gitlab.runner")
```

But you also need to fix the tests themselves on a clean tree!  You can try
```
$ nix eval -f. nixosTests.gitlab.gitlab.drvPath
[...]
error: path 'nixos/tests/gitlab/common/user-account.nix' does not exist
```
