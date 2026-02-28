From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Sat, 28 Feb 2026 05:41:20 +0000
Message-ID: <478074.c3976445590@nixpkgs.nixlore.dev>
In-Reply-To: <478074@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#issuecomment-3976445590
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `pkgs/servers/home-assistant/` has a "component" that depends on `fints`, but to pin that, too, I'll need more time -- it was not immediately obvious to me where a good place for a pin would be.

Why do you want to pin that if it builds fine with version 5?
This would be the required diff:
```diff
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 706a3ff038b9..313a6d3da2e4 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -87,6 +87,8 @@ let
         ];
       });
 
+      fints = self.fints_4;
+
       gspread = super.gspread.overridePythonAttrs (oldAttrs: rec {
         version = "5.12.4";
         src = fetchFromGitHub {
```
