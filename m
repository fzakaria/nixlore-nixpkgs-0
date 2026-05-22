From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Fri, 22 May 2026 19:38:57 +0000
Message-ID: <493004.c4522192351@nixpkgs.nixlore.dev>
In-Reply-To: <493004@nixpkgs.nixlore.dev>
References: <493004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493004#issuecomment-4522192351
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at merging this, but it does not seem to work for me, since there's no `sh` in `HOST_PATH` during fixup.

We also can't unconditionally add `bash` to `buildInputs` since that would cause an infinite loop. I think it would be possible to perform the patching in `curl` and delete `bin/wcurl` in `curlMinimal`, though I need to do more testing.
