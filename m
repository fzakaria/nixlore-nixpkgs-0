From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Fri, 31 Jul 2026 22:35:41 +0000
Message-ID: <535695.c5148036579@nixpkgs.nixlore.dev>
In-Reply-To: <535695@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#issuecomment-5148036579
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `nixosTests.php85` I think:

```
error:
       … while evaluating the attribute 'drvPath'
         at /home/ma27/Projects/nixpkgs/lib/customisation.nix:415:11:
          414|         // {
          415|           drvPath =
             |           ^
          416|             assert condition;

       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `containers.machine.systemd.services.php-fpm.serviceConfig.ExecReload' has conflicting definition values:
       - In `/home/ma27/Projects/nixpkgs/nixos/modules/system/service/systemd/service.nix, via option containers.machine.system.services.php-fpm.systemd.services.""': ""
       - In `/home/ma27/Projects/nixpkgs/nixos/modules/system/service/systemd/service.nix, via option containers.machine.system.services.php-fpm.systemd.services.""': "/nix/store/mp8s10fwm685azvvv1qq7zyf7iajjlj8-coreutils-9.11/bin/kill -USR2 $MAINPID"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.

```
