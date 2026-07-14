From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokapi-cli: init at 2.2.4
Date: Tue, 14 Jul 2026 17:43:33 +0000
Message-ID: <528534.c4972226044@nixpkgs.nixlore.dev>
In-Reply-To: <528534@nixpkgs.nixlore.dev>
References: <528534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528534#issuecomment-4972226044
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need to create a new package. We could do:
```patch
diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
index d70c6a626bab..689de8190e4c 100644
--- a/pkgs/by-name/go/gokapi/package.nix
+++ b/pkgs/by-name/go/gokapi/package.nix
@@ -42,6 +42,7 @@ buildGoModule (finalAttrs: {
   '';
 
   subPackages = [
+    "cmd/cli-uploader"
     "cmd/gokapi"
   ];
 
@@ -50,6 +51,10 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  postInstall = ''
+    mv $out/bin/cli-uploader $out/bin/gokapi-cli
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
```
