From: "josvazg" <josvazg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: Go 1.25 fails to link on MacOS for certain libraries
Date: Tue, 21 Oct 2025 13:21:07 +0000
Message-ID: <450645.c3426619662@nixpkgs.nixlore.dev>
In-Reply-To: <450645@nixpkgs.nixlore.dev>
References: <450645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450645#issuecomment-3426619662
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A better workaround is what was done here:
https://github.com/NixOS/nixpkgs/issues/433688
https://github.com/linode/cluster-api-provider-linode/pull/916/files

Basically use `apple-sdk_15@15.2` (although version 12 seems to work too) but you need to do so only when running on Mac. For multi platform projects you need to use that library only on the affected platform. For instance, for devbox:

```json
    "apple-sdk_15": {
      "version": "15.2",
      "platforms": ["aarch64-darwin", "x86_64-darwin"]
    }
```

Still this is just a troubleshoot. The go package 1.25 should work under nix without further tricks. Given this workaround works, it seems the upstream fix would be to make go 1.25 rely on an appropriate apple SDK version, at least once it most to an stable channel.
