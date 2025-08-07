From: "michaelhthomas" <michaelhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.sdk_10_0
Date: Thu, 07 Aug 2025 03:42:23 +0000
Message-ID: <430989.c3162327641@nixpkgs.nixlore.dev>
In-Reply-To: <430989@nixpkgs.nixlore.dev>
References: <430989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430989#issuecomment-3162327641
X-GitHub-Login: michaelhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `--keep-failed`, `prep-remove-binaries.binlog` appears to be entirely empty. I've attached a zip containing both it and the text log. My `/tmp` isn't a `tmpfs`, and I have plenty of space on disk, so I'm pretty sure that's not the issue here. The package seems to build successfully in a devshell, ~~and I haven't been able to successfully get a coredump otherwise (please lmk if you have any tips for that).~~

[logs.zip](https://github.com/user-attachments/files/21650465/logs.zip)

EDIT: Finally got a coredump by adding `ulimit -c unlimited` to the build script. Here it is: https://filebin.net/yvolu2audbysfx54
