From: "ekzyis" <ekzyis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.5.11 -> 1.6.42
Date: Sat, 04 Oct 2025 10:43:26 +0000
Message-ID: <445315.c3368117177@nixpkgs.nixlore.dev>
In-Reply-To: <445315@nixpkgs.nixlore.dev>
References: <445315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445315#issuecomment-3368117177
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like https://github.com/NixOS/nixpkgs/pull/446921 has the same issue:

> FWIW I tried this on NixOS just now, but updated to `1.6.35` and it is unable to start:
>
> ```
> ╰─$ cursor
> Could not start dynamically linked executable: /home/jaen/.local/share/cursor-agent/versions/2025.09.18-7ae6800/node
> NixOS cannot run dynamically linked executables intended for generic
> linux environments out of the box. For more information, see:
> https://nix.dev/permalink/stub-ld
> ```
>
> Just using the AppImage directly has no such problems. If this version works properly on NixOS then I don't think that should block this PR, it's more of a FYI about a potential problem in future.

I just added the `nixpkgs-unstable` channel:
```
$ sudo nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs-unstable
$ sudo nix-channel --update
```
and updated my NixOS configuration like this:
```diff
diff --git a/configuration.nix b/configuration.nix
index ac4f954..0b184e2 100644
--- a/configuration.nix
+++ b/configuration.nix
@@ -3,8 +3,9 @@
 # https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

 { config, lib, pkgs, ... }:
-
-{
+let
+  unstable = import <nixpkgs-unstable> { config = { allowUnfree = true; }; };
+in {
   nix.settings.experimental-features = [ "nix-command" "flakes" ];
   imports =
     [ # Include the results of the hardware scan.
@@ -168,7 +169,7 @@
     file
     gnumake
     awscli2
-    code-cursor
+    unstable.code-cursor
     pavucontrol
     libnotify
     alsa-tools
```
to then install `code-cursor` from unstable but I get the error above when I try to run `cursor`.
