From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Wed, 29 May 2024 10:15:23 +0000
Message-ID: <315574.c2137057462@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2137057462
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I can't fix it myself:
```nix
(lib.mkIf (lib.trivial.codeName == "Vicuña") { system.nixos.codeName = lib.mkForce "Vicuna"; })
```
results in:
```
       error: The option `system.nixos.codeName' is read-only, but it's set multiple times. Definition values:
       - In `/nix/store/s94zxf55wpvq06d80vjp1s6bzxz32qsl-source/nixos/modules/misc/version.nix': "Vicuña"
       - In `/nix/store/19sqqhhf11l3v5458f52d4npifn8pc24-source/modules/profile/machine/baseline/default.nix': "Vicuna"
```
