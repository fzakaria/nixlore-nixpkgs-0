From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: When using frigate+, model is downloaded at every startup
Date: Wed, 23 Jul 2025 15:57:51 +0000
Message-ID: <427714.c3109231229@nixpkgs.nixlore.dev>
In-Reply-To: <427714@nixpkgs.nixlore.dev>
References: <427714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427714#issuecomment-3109231229
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, upstream stores the model cache within the config dir, which is a bit bonkers.

https://github.com/blakeblackshear/frigate/blob/0c92c3ccfa9bf3da2c5145c40f24c59d46e0921b/frigate/const.py#L7

Here's my proposed change to the nixos module:

```patch
diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 7bc277f89b20..880745958692 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -643,7 +643,8 @@ in
       serviceConfig = {
         ExecStartPre = [
           (pkgs.writeShellScript "frigate-clear-cache" ''
-            rm --recursive --force /var/cache/frigate/*
+            shopt -s extglob
+            rm --recursive --force /var/cache/frigate/!(model_cache)
           '')
           (pkgs.writeShellScript "frigate-create-writable-config" ''
             cp --no-preserve=mode "${format.generate "frigate.yml" filteredConfig}" /run/frigate/frigate.yml
