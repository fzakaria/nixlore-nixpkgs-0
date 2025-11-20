From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versionCheckHook: Check for --version first
Date: Thu, 20 Nov 2025 12:41:38 +0000
Message-ID: <463218.c3557851204@nixpkgs.nixlore.dev>
In-Reply-To: <463218@nixpkgs.nixlore.dev>
References: <463218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463218#issuecomment-3557851204
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> git grep -l -e 'versionCheckProgramArg = "--version";' -e 'versionCheckProgramArg = \[ "--version" \];' | while read f; do
>   sed -i '/versionCheckProgramArg/d' "$f"
>   sed -i '/^$/N;/\n$/D' "$f"
> done
> ```

Why didn't you use the full pattern in the sed commands? Also it seems like the last `sed` command removes any empty line from these files.
