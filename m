From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: add manual entry
Date: Mon, 08 Sep 2025 16:55:24 +0000
Message-ID: <430257.rc2330820310@nixpkgs.nixlore.dev>
In-Reply-To: <430257.patch.3ffa8c334681@nixpkgs.nixlore.dev>
References: <430257@nixpkgs.nixlore.dev> <430257.patch.3ffa8c334681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430257#discussion_r2330820310
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/uv.section.md b/doc/packages/uv.section.md
> @@ -0,0 +1,19 @@
> [...]
> +
> +`uv` is an extremely fast Python package installer and resolver, written in Rust.
> +It manages project dependencies and environments, with support for lockfiles, workspaces, and more.
> +
> +Due to `uv` being unaware that it is running on a NixOS system, by default, it will fetch dynamically-linked Python executables that will fail to run, as NixOS cannot run executables intended for generic Linux environments out of the box.
> +There are two ways to mitigate this:
> +
> +1. Provide `uv` with a statically-linked Python executable (ideally from `nixpkgs`) via the [`UV_PYTHON` environment variable](https://docs.astral.sh/uv/reference/environment/#uv_python). Alternatively, the `--python` flag can also be used, but this is easy to forget. It is also helpful to forbid `uv` from downloading any Python binaries via the [`UV_PYTHON_DOWNLOADS` environment variable](https://docs.astral.sh/uv/reference/environment/#uv_python_downloads) by setting it to `"never"`.

Quotes are generally not part of the value for an environment variable.  We already use ` `` ` to distinguish the value from regular text.

```suggestion
1. Provide `uv` with a statically-linked Python executable (ideally from `nixpkgs`) via the [`UV_PYTHON` environment variable](https://docs.astral.sh/uv/reference/environment/#uv_python). Alternatively, the `--python` flag can also be used, but this is easy to forget. It is also helpful to forbid `uv` from downloading any Python binaries via the [`UV_PYTHON_DOWNLOADS` environment variable](https://docs.astral.sh/uv/reference/environment/#uv_python_downloads) by setting it to `never`.
```
