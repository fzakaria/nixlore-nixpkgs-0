From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: unstable-2024-01-04 -> 2.2.3
Date: Sat, 08 Nov 2025 00:36:21 +0000
Message-ID: <459562.c3505483221@nixpkgs.nixlore.dev>
In-Reply-To: <459562@nixpkgs.nixlore.dev>
References: <459562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459562#issuecomment-3505483221
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fzf-preview` failure is because `warp` haskell package fails with some permission errors on MacOS community builder:

```
[✔]
    discards single occurrences of ^M [✔]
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

But it happens only there. Local builds on my private machines pass. I will rerun `nixpkgs-review` without the community machine.
