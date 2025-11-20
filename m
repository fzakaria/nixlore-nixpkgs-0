From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versionCheckHook: Check for --version first
Date: Thu, 20 Nov 2025 06:22:21 +0000
Message-ID: <463218.c3556104636@nixpkgs.nixlore.dev>
In-Reply-To: <463218@nixpkgs.nixlore.dev>
References: <463218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463218#issuecomment-3556104636
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm maybe we should remove the `versionCheckProgramArg = "--version";` lines now? We are targeting staging anyway so we can live with the large amount of rebuilds. This script can be used:

```sh
git grep -l 'versionCheckProgramArg = "--version";' | while read f; do
  sed -i '/versionCheckProgramArg/d' "$f"
done
```
