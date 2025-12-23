From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-cli: Incorrect installation
Date: Tue, 23 Dec 2025 03:11:05 +0000
Message-ID: <471997.c3684911696@nixpkgs.nixlore.dev>
In-Reply-To: <471997@nixpkgs.nixlore.dev>
References: <471997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471997#issuecomment-3684911696
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the problem:

```
       > Setting npm_config_cache to /nix/store/8w2glmmmmh6qzqlw0wfpgh8qfbzmgqpw-copilot-cli-cf-custom-resources-1.34.1-npm-deps
       > Installing dependencies
       > npm warn deprecated uuid@3.4.0: Please upgrade  to version 7 or higher.  Older versions may use Math.random() in certain circumstances, which is known to be problematic.  See https://v8.dev/blog/math-random for details.
       > npm warn deprecated uuid@3.4.0: Please upgrade  to version 7 or higher.  Older versions may use Math.random() in certain circumstances, which is known to be problematic.  See https://v8.dev/blog/math-random for details.
       > npm error code ENOTCACHED
       > npm error request to https://registry.npmjs.org/hosted-git-info failed: cache mode is 'only-if-cached' but no cached response is available.
       > npm error Log files were not written due to an error writing to the directory: /nix/store/8w2glmmmmh6qzqlw0wfpgh8qfbzmgqpw-copilot-cli-cf-custom-resources-1.34.1-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       >
       > ERROR: npm failed to install dependencies
       >
       > Here are a few things you can try, depending on the error:
       > 1. Set `makeCacheWritable = true`
       >   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
       > 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
       >
       For full logs, run:
         nix log /nix/store/xwl4pjbigh63142bcb2yx19lr3blg5hw-copilot-cli-cf-custom-resources-1.34.1.drv
error: 1 dependencies of derivation '/nix/store/sckxrrynms66z0065kirwcii9v03xgys-copilot-cli-1.34.1.drv' failed to build
```
