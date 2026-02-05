From: "indiv0" <indiv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate 0.17.0-beta2
Date: Thu, 05 Feb 2026 01:02:03 +0000
Message-ID: <483174.c3850512017@nixpkgs.nixlore.dev>
In-Reply-To: <483174@nixpkgs.nixlore.dev>
References: <483174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483174#issuecomment-3850512017
X-GitHub-Login: indiv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LukeChannings Thanks for the PR! I was looking to try out Frigate 17 to play around with YoloV9s. Unfortunately the PR doesn't work for me as-is. There seems to be two issues.

1. Segfault during the `frigate` tests. Seems to be the same issue reported previously https://github.com/NixOS/nixpkgs/issues/444636. Looks to be caused by either protobuf version mismatches or duplicate instances of protobuf, not entirely sure which. `nix-tree` reveals two `protobuf` packages in the dependency graph but they appear to share a version. Perhaps one is statically linked and the other dynamically linked? I've run a `git bisect` and narrowed down the cause to this commit https://github.com/NixOS/nixpkgs/commit/7e474c69eedeace6409f8a7ad61445112b7c34e8 in this PR https://github.com/NixOS/nixpkgs/pull/480163.

I'm guessing this segment is the culprit:

https://github.com/NixOS/nixpkgs/commit/7e474c69eedeace6409f8a7ad61445112b7c34e8#diff-db69d1085268f9b8744db7dc5b2e654cc6ed51646df5018e277bfe4856e9646aL41-L45

@mweinelt searching the issues, it seems like you've encountered these protobuf issues before. Any ideas on what might be the issue?

2. After rebasing on the commit prior to the one with the protobuf changes, I no longer get the segfault, but the `frigate` tests still fail. This time it's just a simple missing Python dependency:

```diff
diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 3d2781da2e45..477b9fc5ef77 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -131,6 +131,7 @@ python3Packages.buildPythonApplication rec {
     distlib
     fastapi
     filelock
+    librosa
     importlib-metadata
     importlib-resources
     google-generativeai
```
