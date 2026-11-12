From: "adsellor" <adsellor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 7.4.1 -> 7.4.2, _64gram: 1.2.11 -> 1.2.12
Date: Thu, 12 Nov 2026 14:33:50 +0000
Message-ID: <586511.c6826493981@nixpkgs.nixlore.dev>
In-Reply-To: <586511@nixpkgs.nixlore.dev>
References: <586511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586511#issuecomment-6826493981
X-GitHub-Login: adsellor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao https://github.com/NixOS/nixpkgs/pull/557896 removed the real Darwin `dylibs` and keeps only `tbd` stubs. I had to link against the system runtime to make it work, I think it'll work here as well.

```nix
postPatch = (old.postPatch or "") + ''
    substituteInPlace Telegram/cmake/telegram_apple_swift_runtime.cmake \
     --replace-fail 'COMMAND "''${swift_bin_dir}/swift-stdlib-tool"' \
     'COMMAND true'
    '';
```
