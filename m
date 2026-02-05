From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: fix wordlists not available in file picker
Date: Thu, 05 Feb 2026 12:36:09 +0000
Message-ID: <486993.r3756846397@nixpkgs.nixlore.dev>
In-Reply-To: <486993@nixpkgs.nixlore.dev>
References: <486993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486993#pullrequestreview-3756846397
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is what worked for me
- add attr `wordlistDirs ? [],` can be empty by default or contain common dir
- use the attr to make the directory and bubblewrap it
```nix
extraBuildCommands = lib.optionalString (wordlistDirs != []) ''
    mkdir -p ${lib.concatStringsSep " " (map (x: "$out/${x}") wordlistDirs)}
  '';
extraBwrapArgs = map (dir: "--ro-bind-try ${dir} ${dir}") wordlistDirs;
```
