From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVcode: disable update checks and add missing tools
Date: Mon, 13 Apr 2026 09:32:49 +0000
Message-ID: <507400.c4235347566@nixpkgs.nixlore.dev>
In-Reply-To: <507400@nixpkgs.nixlore.dev>
References: <507400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507400#issuecomment-4235347566
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason why `glibc` was added to the wrapper?

yes, for getconf that's needed on the 2nd line of lib/vscode/resources/app/out/vs/base/node/ps.sh that runs when ps is missing (and it can given we don't provide procps).

```
  exec('which ps', {}, (err, stdout, stderr) => {
  	if (err || stderr) {
  		if (process.platform !== 'linux') {
  			reject(err || new Error(stderr.toString()));
  		} else {
  			const cmd = JSON.stringify(FileAccess.asFileUri('vs/base/node/ps.sh').fsPath);
  			exec(cmd, {}, ...);
  		}
  	}
  });
```

that appears to be linux-only fallback so the best fix will be ++ lib.optional stdenv.hostPlatform.isLinux glibc.bin as people already suggested and ill commit it up.
