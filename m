From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Sat, 18 Apr 2026 17:40:35 +0000
Message-ID: <511070.c4274237932@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#issuecomment-4274237932
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of testing, I’m using the following command. The only failure I have is nodejs-slim, which appears to be unrelated. It’s having issues with OpenSSL 3.6 and some other things. Previously known problematic builds like Git and libarchive, which failed due to requiring the UTF-8-MAC codec, build fine.

```shell
$ nix build -f . darwin.{AvailabilityVersions,DarwinTools,ICU,IOKitTools,adv_cmds,basic_cmds,binutils,binutils-unwrapped,binutilsDualAs,binutilsDualAs-unwrapped,binutilsNoLibc,bootstrap_cmds,copyfile,developer_cmds,diskdev_cmds,doc_cmds,dyld,file_cmds,libcxx,libffi,libiconv,libpcap,libresolv,libsbuf,libunwind,libutil,locale,lsusb,mail_cmds,misc_cmds,network_cmds,patch_cmds,ps,remote_cmds,removefile,shell_cmds,signingUtils,sigtool,system_cmds,text_cmds,top,trash,xattr} libunistring man-db dotnet-sdk_10 vulkan-caps-viewer mpv
```
