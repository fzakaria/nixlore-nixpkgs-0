From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sun, 29 Mar 2026 12:10:12 +0000
Message-ID: <431820.c4150031631@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-4150031631
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should 1. leave it how it is in nixpkgs with all the dirs share, lib, bin, etc. 2. symlink the 64 binaries in Programs Folder then 32bits in the respective arm, x86 folders with nix-windows in the registry reading `Computer\HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion` [^1]. 3. Write to the registry where it is in Program Files (this again could be done in nix-windows). 

[^1]: You need to read the registry because langauges like german change the folder to Programe. Ref: https://en.wikipedia.org/wiki/Program_Files#Localization
