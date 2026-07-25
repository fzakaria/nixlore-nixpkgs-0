From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.61 -> 0.0.63
Date: Sat, 25 Jul 2026 19:27:56 +0000
Message-ID: <544469.r4780017974@nixpkgs.nixlore.dev>
In-Reply-To: <544469@nixpkgs.nixlore.dev>
References: <544469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544469#pullrequestreview-4780017974
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks like #545026 was what broke it, working on a fix

```console
## run ty
Checking ------------------------------------------------------------ 1/1 files ^MAll checks passed!
## run ruff check
UP045 [*] Use `X | None` for type annotations
   --> build/lib/run_nspawn/__init__.py:161:21
    |
159 |     container_name: str,
160 |     root_dir_str: str,
161 |     shared_dir_str: typing.Optional[str],
    |                     ^^^^^^^^^^^^^^^^^^^^
162 |     interfaces: dict,
163 |     nspawn_options: list[str],
    |
help: Convert to `X | None`
    |
160 |     root_dir_str: str,
    -     shared_dir_str: typing.Optional[str],
161 +     shared_dir_str: str | None,
162 |     interfaces: dict,
    |

PLW1509 `preexec_fn` argument is unsafe when using threads
   --> build/lib/run_nspawn/__init__.py:219:13
    |
217 |                 *cmdline,
218 |             ],
219 |             preexec_fn=print_pid,
    |             ^^^^^^^^^^^^^^^^^^^^
220 |         )
    |

UP045 [*] Use `X | None` for type annotations
   --> run_nspawn/__init__.py:161:21
    |
159 |     container_name: str,
160 |     root_dir_str: str,
161 |     shared_dir_str: typing.Optional[str],
```

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
