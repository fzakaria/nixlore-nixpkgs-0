From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markdown-toc: init at 1.2.0
Date: Tue, 14 Oct 2025 20:14:27 +0000
Message-ID: <452048.c3403458311@nixpkgs.nixlore.dev>
In-Reply-To: <452048@nixpkgs.nixlore.dev>
References: <452048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452048#issuecomment-3403458311
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure how to successfully build this... currently I'm getting the following error:

```
this derivation will be built:
  /nix/store/rik1adc2jpmzjsj0p7c5bbj569f84y73-markdown-toc-1.2.0.drv
building '/nix/store/rik1adc2jpmzjsj0p7c5bbj569f84y73-markdown-toc-1.2.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/jxvnpq3a1k4chjmdza8l49qsb3wi19px-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /nix/var/nix/builds/nix-35596-3652652205/source/package-lock.json and /nix/store/6lhn6hrm6m82ya8avli4wmkb6azqicjg-markdown-toc-1.2.0-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/6lhn6hrm6m82ya8avli4wmkb6azqicjg-markdown-toc-1.2.0-npm-deps
Installing dependencies
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/gray-matter failed: cache mode is 'only-if-cached' but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/6lhn6hrm6m82ya8avli4wmkb6azqicjg-markdown-toc-1.2.0-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
