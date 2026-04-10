From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Fri, 10 Apr 2026 12:55:02 +0000
Message-ID: <507754.c4223877074@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4223877074
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst The CI eval failure log shows the issue:

```
error: attribute 'cctools' missing
at .../pkgs/by-name/ha/handy/package.nix:143:7
```

[Full log](https://github.com/NixOS/nixpkgs/actions/runs/24146456870/job/70461754763)

`cctools` was moved from `darwin.cctools` to a top-level package (`pkgs/by-name/cc/cctools/`). Replace `darwin.cctools` with just `cctools` in the function parameters and `nativeBuildInputs`.

That's likely why it builds on your machine — your local nixpkgs checkout still has the old `darwin.cctools` attribute.
