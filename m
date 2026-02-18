From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: init
Date: Wed, 18 Feb 2026 12:30:43 +0000
Message-ID: <470088.r3819625067@nixpkgs.nixlore.dev>
In-Reply-To: <470088@nixpkgs.nixlore.dev>
References: <470088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470088#pullrequestreview-3819625067
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this with Celeste as I own a copy of that on Itch and downloading worked nicely, sadly the resulting bin was not working when trying to run it, but that has nothing to do with this pr.

All over I think this is a nice addition to nixpkgs and looking at the code it also looks good to me.


```diff
diff --git a/pkgs/by-name/ce/celestegame/celeste.nix b/pkgs/by-name/ce/celestegame/celeste.nix
index 351fb2b042..6c3ed6aa15 100644
--- a/pkgs/by-name/ce/celestegame/celeste.nix
+++ b/pkgs/by-name/ce/celestegame/celeste.nix
@@ -9,6 +9,7 @@
   yq,
   dotnet-runtime_8,
   everest,
+  fetchItchIo,

   executableName ? "Celeste",
   desktopItems ? null,
@@ -58,10 +59,11 @@
   src =
     if overrideSrc == null then
       # TODO: Replace this with fetchItchIo
-      requireFile {
+      fetchItchIo {
         name = "celeste-linux.zip";
         hash = "sha256-phNDBBHb7zwMRaBHT5D0hFEilkx9F31p6IllvLhHQb8=";
-        url = downloadPage;
+        gameUrl = downloadPage;
+        upload = "12748042";
       }
     else
       overrideSrc;
```

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
