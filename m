From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megacmd-bin: init at 2.4.0
Date: Fri, 30 Jan 2026 23:18:00 +0000
Message-ID: <463022.c3826366022@nixpkgs.nixlore.dev>
In-Reply-To: <463022@nixpkgs.nixlore.dev>
References: <463022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463022#issuecomment-3826366022
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't looked into any details but this seems to work for me.
> 
> FYI megacmd seems to still think its 1.7.0 internally? Probably on Mega's side.
> 
> ```
> $ nix build github:lunik1/nixpkgs/megacmd-bin#megacmd-bin && ./result/bin/mega-version
> 
> MEGAcmd version: 1.7.0.0: code 1070000
> ```

`mega-version` is just a bash script that runs
```
mega-exec version "$@"
```
so it just picked up your currently installed mega version.

```
$ ./result/bin/mega-exec version
[Initiating MEGAcmd server in background. Log: /home/corin/.megaCmd/megacmdserver.log]
 ---------------------------------------------------------------------------------------------------------------------------
|                                MEGAcmd has been updated to version 2.4.0.1 - code 2040001                                 |
 ---------------------------------------------------------------------------------------------------------------------------
MEGAcmd version: 2.4.0.1: code 2040001
```
works fine.
