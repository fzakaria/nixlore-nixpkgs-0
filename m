From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 22 Oct 2026 05:05:29 +0000
Message-ID: <571896.c6333184239@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-6333184239
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, happy to include it. One question on the version before I do.

`update.sh` takes the first stable entry in CEF's `index.json` listing builds by date across every branch CEF still maintains (144, 150, 152 and 154 all had stable builds this month). Its last three runs picked 154.0.28 then 150.0.22 (older than the current 151.3.16) and then 152.0.14. nixpkgs-update skips its newer-version check for packages with an update script so only the open #554319 branch stopped the 150.0.22 run.

I'd bump to 154.0.34 and change `update.sh` to pick the highest stable version instead of the newest build. Does that work for you @nyabinary or would you prefer the script change in its own PR?
