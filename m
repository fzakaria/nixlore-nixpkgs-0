From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: prevent yarn from resolving dependencies using git
Date: Tue, 10 Feb 2026 12:03:59 +0000
Message-ID: <488109.c3877185185@nixpkgs.nixlore.dev>
In-Reply-To: <488109@nixpkgs.nixlore.dev>
References: <488109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488109#issuecomment-3877185185
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got [grocy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gr/grocy/package.nix) failing to build and bisected back to this commit: https://hydra.nixos.org/build/321596414

```
yarn install v1.22.22
[1/4] Resolving packages...
(node:62) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `node --trace-deprecation ...` to show where the warning was created)
error Couldn't find the binary git
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
```

EDIT: should've looked further, seems to be addressed by #489040
