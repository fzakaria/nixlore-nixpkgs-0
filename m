From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpmConfigHook: disable version management before any execution of pnpm commands
Date: Wed, 25 Mar 2026 08:19:23 +0000
Message-ID: <503118.c4124625259@nixpkgs.nixlore.dev>
In-Reply-To: <503118@nixpkgs.nixlore.dev>
References: <503118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503118#issuecomment-4124625259
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the links, now I see how the problem happened.

This issue was partially caused by #499831. Before that, $HOME was the dummy, non-writable directory WHEN the first pnpm command was ran, and it skipped trying to download the pnpm version defined in package.json:
```console
splayer> ++++ pnpm --version
splayer>  ERROR  EACCES: permission denied, mkdir '/homeless-shelter/.local/share/pnpm/.tools/pnpm/10.28.1_tmp_55'
```
After $HOME was writable for the whole script, the previous error was gone and it could move on to trying to download the specific pnpm version:
```console
splayer> ++++ pnpm --version
<hanging>
splayer>  ERROR  Command failed with exit code 1: pnpm add pnpm@10.28.1 --loglevel=error --allow-build=@pnpm/exe --no-dangerously-allow-all-builds --config.node-linker=hoisted --config.bin=bin
splayer> For help, run: pnpm help
splayer> +++ echo $'Found \'pnpm\' with version \'\342\200\211ERR_PNPM_META_FETCH_FAIL\342\200\211 GET https://registry.npmjs.org/pnpm: request to https://registry.npmjs.org/pnpm failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org\n\nThis error happened while installing a direct dependency of /build/.home/.local/share/pnpm/.tools/pnpm/10.28.1_tmp_56\''
splayer> Found 'pnpm' with version ' ERR_PNPM_META_FETCH_FAIL  GET https://registry.npmjs.org/pnpm: request to https://registry.npmjs.org/pnpm failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org
```
