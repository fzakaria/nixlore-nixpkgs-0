From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.1.25 -> 1.1.30
Date: Thu, 22 Jan 2026 02:06:22 +0000
Message-ID: <482473.c3782100964@nixpkgs.nixlore.dev>
In-Reply-To: <482473@nixpkgs.nixlore.dev>
References: <482473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482473#issuecomment-3782100964
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the `relax-bun-version-check.patch` isn't applying anymore. It is a simple replacement of a single line in the code, so why not use a `substituteInPlace`?

```nix
  postPatch = ''
    substituteInPlace packages/script/src/index.ts \
      --replace-fail 'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
                     'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
  '';
```
