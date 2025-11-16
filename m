From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sun, 16 Nov 2025 20:29:54 +0000
Message-ID: <462362.c3539326304@nixpkgs.nixlore.dev>
In-Reply-To: <462362@nixpkgs.nixlore.dev>
References: <462362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462362#issuecomment-3539326304
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`aioquic` v0.9.25](https://github.com/aiortc/aioquic/blob/0.9.25/pyproject.toml) is the most recent version that supports cryptography 40. However, a few weeks ago, `ceph` would build with `aioquic` v1.2.0.

~~I imagine this has something to do with the recent Python venv changes. Currently bisecting to understand what caused this. A possible solution would be to pin the version and disable the runtime dependencies check for `aioquic`.~~ Caused by https://github.com/NixOS/nixpkgs/commit/8ea6d8cbff2ce4224549de77a75e79220fcf0c62.
