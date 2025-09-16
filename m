From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 4.4.1-stable -> 4.5-stable
Date: Tue, 16 Sep 2025 16:14:24 +0000
Message-ID: <443435.c3299467624@nixpkgs.nixlore.dev>
In-Reply-To: <443435@nixpkgs.nixlore.dev>
References: <443435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443435#issuecomment-3299467624
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to get the update script to work, I had to do:

```patch
--- a/pkgs/development/tools/godot/export-templates-bin.nix
+++ b/pkgs/development/tools/godot/export-templates-bin.nix
@@ -39,9 +39,6 @@ let
       mv templates "$templates/$version"
     '';
 
-    # this allows update-source-version to work
-    passthru.src = self;
-
     meta = {
       inherit (godot.meta)
         changelog
```

Did you have this problem too?
