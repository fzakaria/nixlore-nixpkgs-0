From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.*: fix build with Darwin sandbox enabled
Date: Tue, 24 Feb 2026 10:25:46 +0000
Message-ID: <493203.c3950656406@nixpkgs.nixlore.dev>
In-Reply-To: <493203@nixpkgs.nixlore.dev>
References: <493203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493203#issuecomment-3950656406
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't test these builds, because building with the sandbox enabled fails on the community builder earlier in the dependency chain for `warp` with:

```
  range requests
Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
    ("2-3","23",Just "2-3/16") [✘]
Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
    ("5-","56789abcdef",Just "5-15/16") [✘]
Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
    ("5-8","5678",Just "5-8/16") [✘]
Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
    ("-3","def",Just "13-15/16") [✘]
Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
    ("16-","",Just "*/16") [✘]
Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
    ("-17","0123456789abcdef",Nothing) [✘]
  partial files
Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
    (2,2,"23") [✘]
Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
    (0,2,"01") [✘]
Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
    (3,8,"3456789a") [✘]
```
