From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 12 Oct 2026 05:56:46 +0000
Message-ID: <569784.c6118628372@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6118628372
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The move from `python3Packages` to top-level broke the `headroom proxy` command which re-execs Python and requires re-importing the `headroom` package.

Let me fix & verify that.

---

This fails on Darwin, but works on Linux:

```sh
nix run github:NixOS/nixpkgs/fc8c84a279555a6ce7f4f916bd4a17ffed224c9a#headroom -- proxy
```
