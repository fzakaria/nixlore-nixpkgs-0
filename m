From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evcxr: fails at runtime with "error renaming libctx.dylib" on Darwin
Date: Sat, 13 Dec 2025 19:56:32 +0000
Message-ID: <470474.c3649755109@nixpkgs.nixlore.dev>
In-Reply-To: <470474@nixpkgs.nixlore.dev>
References: <470474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470474#issuecomment-3649755109
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking more closely at <https://github.com/evcxr/evcxr/issues/192>, the darwin issue is a local config problem, related to the following in my `.cargo/config.toml`:
```
[build]
build-dir = "{cargo-cache-home}/build/{workspace-path-hash}"
```
Closing the darwin issue as user error, opening https://github.com/NixOS/nixpkgs/issues/470532 for the nixos mold issue.
