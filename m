From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardware.displaylink: fix unknown driver assertion
Date: Sat, 28 Feb 2026 03:09:45 +0000
Message-ID: <491981.c3976214897@nixpkgs.nixlore.dev>
In-Reply-To: <491981@nixpkgs.nixlore.dev>
References: <491981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491981#issuecomment-3976214897
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the issue now:
```
error:
       … while calling the 'head' builtin
         at /nix/store/0g31vddiqz86jinq5afam5i0g4cp4n1y-source/lib/attrsets.nix:1713:13:
         1712|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1713|             head values
             |             ^
         1714|           else

       … while evaluating the attribute 'value'
         at /nix/store/0g31vddiqz86jinq5afam5i0g4cp4n1y-source/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/0g31vddiqz86jinq5afam5i0g4cp4n1y-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `services.xserver.externallyConfiguredDrivers':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.xserver.externallyConfiguredDrivers' was accessed but has no value defined. Try setting the option.
```
