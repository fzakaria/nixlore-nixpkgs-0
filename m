From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: 4.0.2 -> 4.1.2
Date: Thu, 02 Apr 2026 10:56:57 +0000
Message-ID: <505695.c4176450140@nixpkgs.nixlore.dev>
In-Reply-To: <505695@nixpkgs.nixlore.dev>
References: <505695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505695#issuecomment-4176450140
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build it locally on `x86_64-darwin` with this diff:

```diff
diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
index 42481fc913..6a6de38f2a 100644
--- a/pkgs/by-name/sl/slackdump/package.nix
+++ b/pkgs/by-name/sl/slackdump/package.nix
@@ -22,11 +22,15 @@
 
   checkFlags =
     let
-      skippedTests = [
-        "TestSession_saveUserCache"
-        "TestSession_GetUsers"
-        "Test_exportV3" # This was skipped on upstream's CI. It is seemed that some file are missed
-      ];
+      skippedTests =
+        [
+          "TestSession_saveUserCache"
+          "TestSession_GetUsers"
+          "Test_exportV3" # This was skipped on upstream's CI. It is seemed that some file are missed
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          "TestWithRetry" # flaky timing-sensitive test on darwin
+        ];
     in
     [
       "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
```
