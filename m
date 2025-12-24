From: "Sporif" <Sporif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Wed, 24 Dec 2025 22:18:56 +0000
Message-ID: <473068.c3690561084@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3690561084
X-GitHub-Login: Sporif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > I'm going to go ahead and update this PR to remove the SUID wrapper. Still unsure what to do about the packages with a hard dependency on the wrapper 😕.

I think the ideal solution would be to modify such packages to replace the wrapper with the agent's store path. Alternatively, we could keep the wrapper but remove its suid attribute like so:  
```
security.wrappers.polkit-agent-helper-1.setuid = false;
```
Although I am not sure if this will work across all packages, or break something else.
