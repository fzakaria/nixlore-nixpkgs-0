From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildPython*: overrideStdenvCompat: lower warnings down to the stdenv override value
Date: Mon, 05 Jan 2026 16:45:37 +0000
Message-ID: <477208.patch.5b114f0534d8@nixpkgs.nixlore.dev>
In-Reply-To: <477208@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208/commits/5b114f0534d820d60186d402e8964b64d67e810e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If Nix supports lazy attribute names in the future,
this change will make `<python package>.override` warning-free
and make such warning (or future throw) remediateable
via another override.
---
 pkgs/development/interpreters/python/python-packages-base.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 74ae67e1b563..1fe5fcbaf60e 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -63,8 +63,8 @@ let
             '';
         in
         if !(lib.isFunction args) && (args ? stdenv) then
-          applyMsgStdenvArg (getName args) (
-            f'.override { inherit (args) stdenv; } (removeAttrs args [ "stdenv" ])
+          f'.override { stdenv = applyMsgStdenvArg (getName args) args.stdenv; } (
+            removeAttrs args [ "stdenv" ]
           )
         else
           f args
