From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: fix darwin build
Date: Sat, 14 Nov 2026 23:49:15 +0000
Message-ID: <588389.c6886128978@nixpkgs.nixlore.dev>
In-Reply-To: <588389@nixpkgs.nixlore.dev>
References: <588389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588389#issuecomment-6886128978
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why would it need re-plistbuddy, plistbuddy is a system binary on macos and will always be there
> 
> also this would make it import re-plistbuddy on linux, plistbuddy is not needed at all on linux

I switched to re-plistbuddy because  `/usr/libexec/PlistBuddy` fails with `error: /usr/libexec/PlistBuddy: Operation not permitted` in a sandboxed darwin build, Impactor is the only package that calls it directly in nixpkgs versus using re-plistbuddy (see dolphin-emu, pinentry-mac, librecad, qtbase). 

re-plistbuddy is only a function argument, and it's used only inside the lib.optionalString stdenv.hostPlatform.isDarwin install. Nix evaluates lazily, so nothing on Linux touches it.
