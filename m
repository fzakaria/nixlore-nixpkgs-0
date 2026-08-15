From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Sat, 15 Aug 2026 15:13:10 +0000
Message-ID: <529621.c5302850213@nixpkgs.nixlore.dev>
In-Reply-To: <529621@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#issuecomment-5302850213
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to resolve the merge-conflict in `nixos/doc/manual/release-notes/rl-2611.section.md` (once again).
I also spotted and fixed a small typo in `nixos/modules/services/continuous-integration/forgejo-runner.nix`:

~~~
$ git diff baff5bdad462d69c2fab36e120bdb1d6407125eb..8c41ed6a6be4926301c7f8f7a71ffcf9cd40bc96 -- nixos/modules/services/continuous-integration/forgejo-runner.nix
~~~

~~~diff
diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
index 83632285476c..9bab58f27fb8 100644
--- a/nixos/modules/services/continuous-integration/forgejo-runner.nix
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -86,7 +86,7 @@ in
                 Assuming you are migrating from `services.gitea-actions-runner', you will need to:

                  1. Find the old `.runner' file of your previously registered runner. You will need
-                    to extract two values from it. Given the instance name of "${name}", it should
+                    to extract two values from it. Given the instance name of "${name}", you should
                     be able to find it at `/var/lib/gitea-runner/${name}/.runner'.

                  2. Read the contents of it, for example using `cat /var/lib/gitea-runner/native/.runner'.
@@ -107,7 +107,7 @@ in
                 Assuming you are migrating from `services.gitea-actions-runner', you will need to:

                  1. Find the old `.runner' file of your previously registered runner. You will need
-                    to extract two values from it. Given the instance name of "${name}", it should
+                    to extract two values from it. Given the instance name of "${name}", you should
                     be able to find it at `/var/lib/gitea-runner/${name}/.runner'.

                  2. Read the contents of it, for example using `cat /var/lib/gitea-runner/native/.runner'.

~~~

Full git range-diff
```shellSession
$ git range-diff master baff5bdad462d69c2fab36e120bdb1d6407125eb 8c41ed6a6be4926301c7f8f7a71ffcf9cd40bc96
```
```
1:  e44507892dbd ! 1:  69fb5c082f9a nixos/forgejo-runner: init
    @@ Commit message
      ## nixos/doc/manual/release-notes/rl-2611.section.md ##
     @@
      
    - - [Koito](https://koito.io/), a modern, themeable scrobbler that you can use with any program that scrobbles to a custom ListenBrainz URL. Available as [services.koito](#opt-services.koito.enable).
    + - [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with `nix.buildMachines`.
      
     +- [Forgejo Runner](https://forgejo.org/docs/latest/admin/actions/), a daemon for Forgejo Actions. Available as [services.forgejo-runner](#opt-services.forgejo-runner.instances).
     +
    - - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
    + - [Koito](https://koito.io/), a modern, themeable scrobbler that you can use with any program that scrobbles to a custom ListenBrainz URL. Available as [services.koito](#opt-services.koito.enable).
      
    - - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
    + - [Zapret2](https://github.com/bol-van/zapret2), an extensible DPI bypass program. Available as [services.zapret2](#opt-services.zapret2.enable).
     
      ## nixos/modules/module-list.nix ##
     @@
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +                Assuming you are migrating from `services.gitea-actions-runner', you will need to:
     +
     +                 1. Find the old `.runner' file of your previously registered runner. You will need
    -+                    to extract two values from it. Given the instance name of "${name}", it should
    ++                    to extract two values from it. Given the instance name of "${name}", you should
     +                    be able to find it at `/var/lib/gitea-runner/${name}/.runner'.
     +
     +                 2. Read the contents of it, for example using `cat /var/lib/gitea-runner/native/.runner'.
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +                Assuming you are migrating from `services.gitea-actions-runner', you will need to:
     +
     +                 1. Find the old `.runner' file of your previously registered runner. You will need
    -+                    to extract two values from it. Given the instance name of "${name}", it should
    ++                    to extract two values from it. Given the instance name of "${name}", you should
     +                    be able to find it at `/var/lib/gitea-runner/${name}/.runner'.
     +
     +                 2. Read the contents of it, for example using `cat /var/lib/gitea-runner/native/.runner'.
2:  baff5bdad462 = 2:  8c41ed6a6be4 nixos/tests/forgejo: test `nixos/forgejo-runner`

```
