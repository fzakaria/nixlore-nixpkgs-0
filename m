From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Mon, 15 Jun 2026 12:57:33 +0000
Message-ID: <492436.c4708149630@nixpkgs.nixlore.dev>
In-Reply-To: <492436@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#issuecomment-4708149630
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing the update script. You are right, using `coproc` is definitely hurting simplicity of this script, but I find the resulting structure quite elegant. Sadly the file-descriptor assignments are necessary to interact with `coproc`s correctly, as without them, the returned fd's might be closed when trying to read them.
As you observed correctly in your comments, this script mixes zsh and bash features, because it started as simple zsh script with no `coproc` in sight and evolved over roughly a year now. Because of this I made use of `shellcheck` to find those inconsistencies, but it seems it didn't catch all of them.

I will try to find the time to rewrite the script in python, but I can't promise a timeline.
What I already have done, is incorporate your suggestions into a new branch, which is also updated for the new `2026.5` build steps:

https://github.com/NixOS/nixpkgs/compare/master...B4dM4n:nixpkgs:authentik-update-script2#diff-eea8dbac629b79f1cd93e03142e30febcf90a6bf8e587b8285d7cdde07f99c70

These build changes also minimize the complexity of the script a bit, as there is only one source left and all (now six) hashes depend only on this source.

I will open a new PR later/tomorrow for the new branch.

Regarding the hash mismatches, I can also reproduce them and in addition found different `webuiHashes`:

```shell
% LC_ALL=C.utf-8 diff -ru /nix/store/jrv7qc1bwc4x5w7sip8vxhg172hlfggg-authentik-webui-deps-2025.12.5 /nix/store/9ls6k3b3lhhiqsz334sxr60d5mbsgvmc-authentik-webui-deps-2025.12.5
Only in /nix/store/jrv7qc1bwc4x5w7sip8vxhg172hlfggg-authentik-webui-deps-2025.12.5/node_modules: @emnapi
diff: /nix/store/jrv7qc1bwc4x5w7sip8vxhg172hlfggg-authentik-webui-deps-2025.12.5/node_modules/@goauthentik/core: No such file or directory
Only in /nix/store/9ls6k3b3lhhiqsz334sxr60d5mbsgvmc-authentik-webui-deps-2025.12.5/node_modules/@swagger-api/apidom-parser-adapter-yaml-1-2/node_modules: tree-sitter
diff: /nix/store/jrv7qc1bwc4x5w7sip8vxhg172hlfggg-authentik-webui-deps-2025.12.5/node_modules/formdata-polyfill: No such file or directory
diff: /nix/store/jrv7qc1bwc4x5w7sip8vxhg172hlfggg-authentik-webui-deps-2025.12.5/node_modules/lex: No such file or directory
diff: /nix/store/jrv7qc1bwc4x5w7sip8vxhg172hlfggg-authentik-webui-deps-2025.12.5/node_modules/node-domexception: No such file or directory
Only in /nix/store/9ls6k3b3lhhiqsz334sxr60d5mbsgvmc-authentik-webui-deps-2025.12.5/node_modules: tree-sitter
```

My current guess is, that minor nodejs version updates slightly affect the installed packages.

We could include the nodejs version in the output, to force a recalculation with each nodejs update, but this seems very disruptive.
Unless `prefetch-npm-deps` learns to handle multiple workspace projects, we might be out of luck here for actually stable hashes.
