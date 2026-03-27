From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Fri, 27 Mar 2026 08:00:20 +0000
Message-ID: <496820.c4140844933@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4140844933
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lenianiva this has nothing to do with `DynamicUser` and I felt like we already established that.

Whether `RuntimeDirectoryMode=0755` is a default we want to ship is up for discussion.
I suppose I could have explained a bit better (or at all, really) as to why I think it is an acceptable and secure default in my wall of text above.

`0755 == rwxr-xr-x` means `/run/openbao` would be world-readable, just like the `/nix/store`. This is a red flag, I agree with that as a general rule. The nuance with this is that we enforce a very restrictive `UMask=0077`. Meaning by default a socket in `/run/openbao` has `0700` permissions. So even if you have a socket in your world-readable `RuntimeDirectory`, it would only be accessible by the `openbao` user itself, thus secure by default.

Additionally, having the `RuntimeDirectory` world-readable but not world-writable prevents other services from messing with the contents of it.

The changes I proposed to `PrivateUsers` and `SystemCallFilter` on the other hand allow OpenBao to make use of `socket_mode`, `socket_user` and `socket_group`, in case a users opts to set those, as mentioned in my earlier comment. This allows you to modify the socket to your liking, including making it owned by a different group (e.g. `caddy`) and a mode like `0220`. Just be aware of <https://github.com/openbao/openbao/issues/2594> and that non-root users cannot "give away" their files to other users via `chown`.

Also note that you can have all the 3 conditions you listed. There are even multiple ways to achieve this. E.g.
```diff
diff --git a/test/openbao.nix b/test/openbao.nix
index a7ec746..3c1b5d3 100644
--- a/test/openbao.nix
+++ b/test/openbao.nix
@@ -17,6 +17,7 @@ in {
     in {
       networking.hosts."127.0.0.1" = [domain];
       systemd.services = {
+        caddy.serviceConfig.SupplementaryGroups = [ "openbao" ];
         openbao = {
           after = ["postgresql.service"];
           serviceConfig = {
@@ -25,7 +26,7 @@ in {
             Group = "openbao";
             #DynamicUser = lib.mkForce false;
             RuntimeDirectoryMode = lib.mkForce "0770";
-            UMask = lib.mkForce "0007";
+            UMask = lib.mkForce "0077";
             PrivateUsers = lib.mkForce "identity";
             SystemCallFilter = [
               "@system-service"

```
or
```diff
diff --git a/test/openbao.nix b/test/openbao.nix
index a7ec746..eac8316 100644
--- a/test/openbao.nix
+++ b/test/openbao.nix
@@ -17,6 +17,7 @@ in {
     in {
       networking.hosts."127.0.0.1" = [domain];
       systemd.services = {
+        caddy.serviceConfig.SupplementaryGroups = [ "openbao" ];
         openbao = {
           after = ["postgresql.service"];
           serviceConfig = {
@@ -74,9 +75,6 @@ in {
               };
               unix = {
                 type = "unix";
-                socket_mode = "0660";
-                socket_user = "openbao";
-                socket_group = "caddy";
               };
             };
             seal.static = {
```
though I am not sure why you set `UMask = lib.mkForce "0007"`.

Hope that explains it a bit better. I can expand on that further, if that helps, just let me know.

As for the Discourse Topic, TLATER is right that systemd sockets would be the best solution for this. Unfortunately, they are currently not implemented by upstream. I checked that before writing my wall of text fwiw.
