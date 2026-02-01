From: "cdo256" <cdo256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartz: init at 4.5.2
Date: Sun, 01 Feb 2026 19:29:33 +0000
Message-ID: <485894.c3831814965@nixpkgs.nixlore.dev>
In-Reply-To: <485894@nixpkgs.nixlore.dev>
References: <485894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485894#issuecomment-3831814965
X-GitHub-Login: cdo256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah this works for `quartz create` but not `quartz build`:

```
[N] [19:25:51] cdo@peter /home/cdo/src/nixpkgs  
> cd ~/src/octowiki; nix run ~/src/nixpkgs#quartz
Not enough non-option arguments: got 0, need at least 1
[I] [19:26:44] cdo@peter /home/cdo/src/octowiki [1] 
> cd ~/src/octowiki; nix run ~/src/nixpkgs#quartz -- build

 Quartz v4.5.2  

✘ [ERROR] Could not resolve "./quartz/build.ts"

Couldn't parse Quartz configuration: ./quartz/build.ts
TypeError [ERR_INVALID_ARG_TYPE]: The "text" argument must be of type string. Received an instance of Error
    at styleText (node:util:240:3)
    at file:///nix/store/2g3vxg3rbmdxdhpqvbknslxg2bwqgbrr-quartz-4.5.2/lib/node_modules/@jackyzha0/quartz/quartz/cli/handlers.js:337:30
    at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
    at async build (file:///nix/store/2g3vxg3rbmdxdhpqvbknslxg2bwqgbrr-quartz-4.5.2/lib/node_modules/@jackyzha0/quartz/quartz/cli/handlers.js:335:20)
    at async handleBuild (file:///nix/store/2g3vxg3rbmdxdhpqvbknslxg2bwqgbrr-quartz-4.5.2/lib/node_modules/@jackyzha0/quartz/quartz/cli/handlers.js:482:5)
    at async Object.handler (file:///nix/store/2g3vxg3rbmdxdhpqvbknslxg2bwqgbrr-quartz-4.5.2/lib/node_modules/@jackyzha0/quartz/quartz/bootstrap-cli.mjs:36:5) {
  code: 'ERR_INVALID_ARG_TYPE'
}
[N] [19:26:54] cdo@peter /home/cdo/src/octowiki [1] 
> 
```

It might be worth scrapping this PR, the config system being TypeScript really doesn't play well with reproducible builds.

I'll close this now. I think making a Nix package for this is the wrong approach.
