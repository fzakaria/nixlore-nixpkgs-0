From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: low-hanging fruits / cleanups
Date: Sun, 26 Oct 2025 12:11:36 +0000
Message-ID: <448835.c3448465157@nixpkgs.nixlore.dev>
In-Reply-To: <448835@nixpkgs.nixlore.dev>
References: <448835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448835#issuecomment-3448465157
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks with `boot.initrd.systemd.enable = true;`:
```
       error: undefined variable 'isSet'
       at /nix/store/6m7aq88zhbw5qscpj0g6gyywmac27b7l-source/nixos/modules/system/boot/systemd/initrd.nix:533:65:
          532|       }
          533|       // optionalAttrs (with config.system.build.kernel.config; isSet "MODULES" -> isYes "MODULES") {
             |                                                                 ^
          534|         "/lib".source = "${config.system.build.modulesClosure}/lib";
```
