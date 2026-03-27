From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor-fhs: fix Codex CLI library dependencies
Date: Fri, 27 Mar 2026 14:54:19 +0000
Message-ID: <500369.c4143195202@nixpkgs.nixlore.dev>
In-Reply-To: <500369@nixpkgs.nixlore.dev>
References: <500369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500369#issuecomment-4143195202
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcap seems rather specific, that's probably a better use case for using the FHS utility function we already expose.

Using that to create your own FHS is very cheap and the codex use case could be added to the wiki as an example.

In this case, the snippet would be:

```nix
pkgs.zed-editor.fhsWithPackages (pkgs: [
  pkgs.libcap
  pkgs.zlib
])
```
