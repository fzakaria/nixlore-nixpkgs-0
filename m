From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: task-master-ai: 0.26.0 build fails with NPM errors
Date: Sun, 21 Sep 2025 13:09:44 +0000
Message-ID: <443193.c3315986536@nixpkgs.nixlore.dev>
In-Reply-To: <443193@nixpkgs.nixlore.dev>
References: <443193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443193#issuecomment-3315986536
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with defuddle-cli/xmlchars

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fdbry2bhgdrphl94x63mhhs6yvb7j0ap-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/49rh519zjh1f0cnkpylgwga6p5ln9lwk-defuddle-cli-0.6.6-npm-deps/p>
Setting npm_config_cache to /nix/store/49rh519zjh1f0cnkpylgwga6p5ln9lwk-defuddle-cli-0.6.6-npm-deps
Installing dependencies
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/xmlchars failed: cache mode is 'only-if-cached' but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/49rh519zjh1f0cnkpylgwga6p5ln9lwk-defuddle-cli-0.6.>
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual erro>
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
