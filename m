From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: Starts in the wrong working directory
Date: Fri, 10 Apr 2026 21:47:48 +0000
Message-ID: <442285.c4226983133@nixpkgs.nixlore.dev>
In-Reply-To: <442285@nixpkgs.nixlore.dev>
References: <442285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442285#issuecomment-4226983133
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess would be that it may have mistakened `process.argv[1]` as the project path because this path in nix store is the path we pass as $1 in the wrapper ($0 is the Electron executable). However, it does not look like this is the cause as I look at the relevant [source code](https://github.com/rstudio/rstudio/blob/v2026.01.2%2B418/src/node/desktop/src/main/application-launch.ts#L62-L92).
