From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Switch retry() to use monotonic timer
Date: Fri, 09 Jan 2026 20:38:02 +0000
Message-ID: <474139.c3730495779@nixpkgs.nixlore.dev>
In-Reply-To: <474139@nixpkgs.nixlore.dev>
References: <474139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474139#issuecomment-3730495779
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke most of `nixosTests.lomiri`.

Example: `nixosTests.lomiri.desktop-basics`

```
vm-test-run-lomiri-desktop-basics> machine: Ensuring launcherColor #5277C3 stays present on the screen:
vm-test-run-lomiri-desktop-basics> !!! Test "lomiri starts" failed with error: "retry() got an unexpected keyword argument 'timeout'"
```

Changing the parameter name to `timeout_seconds` fails to pass type checking:

```
nixos-test-driver-lomiri-desktop-basics> testScriptWithTypes:16: note: "__call__" of "RetryProtocol" defined here
nixos-test-driver-lomiri-desktop-basics> testScriptWithTypes:121: error: Unexpected keyword argument "timeout_seconds"
nixos-test-driver-lomiri-desktop-basics> for "__call__" of "RetryProtocol"  [call-arg]
nixos-test-driver-lomiri-desktop-basics>         retry(fn=check_for_color_continued_presence(launcherColor), timeou...
nixos-test-driver-lomiri-desktop-basics>         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~...
```
https://github.com/NixOS/nixpkgs/blob/aacf3e4bc0c79eece6cbaf486087a49884f477ba/nixos/lib/test-script-prepend.py#L44
https://github.com/NixOS/nixpkgs/blob/aacf3e4bc0c79eece6cbaf486087a49884f477ba/nixos/lib/test-script-prepend.py#L15-L17

I can remove the named parameters, but surely that's not intended right?
