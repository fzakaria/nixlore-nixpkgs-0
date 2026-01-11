From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jackett
Date: Sun, 11 Jan 2026 19:21:40 +0000
Message-ID: <478145.c3735510761@nixpkgs.nixlore.dev>
In-Reply-To: <478145@nixpkgs.nixlore.dev>
References: <478145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478145#issuecomment-3735510761
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does a change like this help?
```diff
diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 730eaaefa257..e9fefe6502b6 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -44,6 +44,11 @@ buildDotnetModule rec {
   nativeCheckInputs = [ mono ];
   testProjectFile = "src/Jackett.Test/Jackett.Test.csproj";
 
+  disabledTests = [
+    # Time-dependent
+    "Jackett.Test.Common.Indexers.CardigannIndexerHtmlTests.TestCardigannHtmlAsync"
+  ];
+
   postFixup = ''
     # For compatibility
     ln -s $out/bin/jackett $out/bin/Jackett || :
```
