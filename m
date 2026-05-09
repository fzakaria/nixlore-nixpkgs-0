From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lychee: 0.23.0 -> 0.24.1
Date: Sat, 09 May 2026 21:16:36 +0000
Message-ID: <514684.c4413690384@nixpkgs.nixlore.dev>
In-Reply-To: <514684@nixpkgs.nixlore.dev>
References: <514684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514684#issuecomment-4413690384
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomas-zahner you're right. The test assertion was a bit too detailed. I've switched it to use the JSON format, which I expect to be more stable.
Do my changes look ok to you?

The update commit lgtm, and bash completion works :tada: 
```console
$ nix-shell -I nixpkgs=. -p lychee

[nix-shell:~/src/nixpkgs+514684]$ lychee 
-c                       -E                       -p                       --extensions             --max-redirects          --scheme                 --exclude-loopback       --timeout                --no-ignore              --cookie-jar
-v                       -H                       -h                       --default-extension      --max-retries            --offline                --include-mail           --retry-wait-time        --hidden                 --include-wikilinks
```
\+ continued impressive list of flags

I don't use the other shells, so I wouldn't be a good tester for it, but I think we can mostly trust `installShellCompletion` to do the right thing now that we know it works for bash. It's not critical.
