From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: filter out nspawn tests on darwin
Date: Mon, 17 Aug 2026 01:15:55 +0000
Message-ID: <553474.c5310725976@nixpkgs.nixlore.dev>
In-Reply-To: <553474@nixpkgs.nixlore.dev>
References: <553474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553474#issuecomment-5310725976
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK it's not exactly zero rebuilds but AFAIU those are expected:

```
jq '.rebuildsByKernel, .rebuildsByPlatform' changed-paths.json
{
  "darwin": [],
  "linux": [
    "nixos-install-tools",
    "tests.nixos-functions.nixos-test"
  ]
}
{
  "aarch64-linux": [
    "nixos-install-tools",
    "tests.nixos-functions.nixos-test"
  ],
  "x86_64-linux": [
    "nixos-install-tools",
    "tests.nixos-functions.nixos-test"
  ]
}
```
