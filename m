From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tornado: 6.5.8 -> 6.6.1
Date: Tue, 01 Dec 2026 16:10:12 +0000
Message-ID: <596160.c7317150462@nixpkgs.nixlore.dev>
In-Reply-To: <596160@nixpkgs.nixlore.dev>
References: <596160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596160#issuecomment-7317150462
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  LLM generated comment
Review was limited to `python3{13,14}Packages.tornado` and tornado's direct dependents (Python 3.13). It ran on `master` rather than `staging` to make use of the binary cache, with the tornado commit (a4d6bb91d592) cherry-picked as 5cc33317e2d8. The changed files are identical on both branches.

- The 7 failures are all caused by one test in `python313Packages.jupyterlab-server` (`test_themes_handler`), which hits the new tornado 6.6 `HTTPServerRequest` DeprecationWarning. That is fixed by the second commit (38f594ba2769). With it, jupyterlab-server, jupyterlab, notebook, jupyterhub, jupyterhub-systemdspawner, nbdime, oauthenticator, streamlit, jupyter and pydeck all build.
- `python313Packages.mitmproxy` is not in the report because it is marked broken.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package calibre-web --package python313Packages.webssh --package python313Packages.luigi --package pinnwand --package python313Packages.deezer-python --package python313Packages.jupyterhub-systemdspawner --package python313Packages.jupyter-server --package python313Packages.pyalgotrade --package boofuzz --package python313Packages.notebook --package python313Packages.pycares --package python313Packages.slack-bolt --package python313Packages.snakeviz --package python313Packages.jupyterlab --package python313Packages.pika --package python313Packages.streamlit --package python313Packages.apscheduler --package python313Packages.livereload --package python313Packages.webthing --package python313Packages.meshcat --package python313Packages.gunicorn --package motioneye --package python313Packages.nvchecker --package sonota --package python313Packages.ws4py --package python313Packages.nbdime --package python313Packages.ipykernel --package python313Packages.tenacity --package python313Packages.kantoku --package python313Packages.flower --package python313Packages.bonsai --package python313Packages.python-engineio --package python313Packages.python-telegram-bot --package python313Packages.pyzmq --package python313Packages.urwid --package python313Packages.oauthenticator --package python313Packages.urllib3 --package moonraker --package python313Packages.threadloop --package bup --package python313Packages.ipyparallel --package python313Packages.pydruid --package python313Packages.elastic-apm --package python313Packages.streamz --package python313Packages.aspectlib --package rapid-photo-downloader --package python313Packages.apispec-webframeworks --package python313Packages.intake --package python313Packages.pytest-tornado --package python313Packages.bokeh --package python313Packages.tornado --package python313Packages.pybreaker --package bbot --package python313Packages.jupyterhub --package python313Packages.mkdocs-drawio-exporter --package python313Packages.srsly --package octoprint --package python313Packages.pytest-tornasync --package python313Packages.circus --package python313Packages.jupyter-client --package python313Packages.urllib3-future --package python313Packages.mitmproxy --package python314Packages.tornado --package python313Packages.arelle-release --package python313Packages.distributed --package python313Packages.terminado --package salt --package python313Packages.sockjs-tornado --package python313Packages.pypugjs --package python313Packages.nipap --package python313Packages.webargs --package garmindb --package python313Packages.matplotlib`
Commit: `5cc33317e2d894c14e8108c5162a20e5b3906496`

---
Assisted by Claude Code (Claude Opus 5.5).

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterlab
- python313Packages.nbdime
- python313Packages.notebook
- python313Packages.jupyterhub
- python313Packages.oauthenticator
- python313Packages.streamlit

  ✅ 65 packages built:

- boofuzz
- moonraker
- motioneye
- bup
- python313Packages.apscheduler
- pinnwand
- python313Packages.apispec-webframeworks
- bbot
- python313Packages.bonsai
- python313Packages.aspectlib
- python313Packages.arelle-release
- octoprint
- python313Packages.circus
- python313Packages.deezer-python
- python313Packages.gunicorn
- python313Packages.distributed
- python313Packages.ipykernel
- garmindb
- calibre-web
- python313Packages.jupyter-client
- python313Packages.ipyparallel
- python313Packages.elastic-apm
- python313Packages.jupyter-server
- python313Packages.livereload
- python313Packages.flower
- python313Packages.matplotlib
- python313Packages.meshcat
- python313Packages.luigi
- python313Packages.nipap
- python313Packages.kantoku
- python313Packages.pika
- python313Packages.pybreaker
- python313Packages.pycares
- python313Packages.nvchecker
- python313Packages.pypugjs
- python313Packages.pytest-tornado
- python313Packages.pytest-tornasync
- python313Packages.python-engineio
- python313Packages.pydruid
- python313Packages.pyzmq
- python313Packages.pyalgotrade
- python313Packages.snakeviz
- python313Packages.sockjs-tornado
- python313Packages.srsly
- python313Packages.python-telegram-bot
- python313Packages.streamz
- python313Packages.tenacity
- python313Packages.terminado
- python313Packages.threadloop
- python313Packages.tornado
- python313Packages.urllib3
- python313Packages.urllib3-future
- python313Packages.urwid
- python313Packages.webargs
- python313Packages.webssh
- python313Packages.webthing
- python313Packages.ws4py
- python314Packages.tornado
- python313Packages.bokeh
- salt
- rapid-photo-downloader
- python313Packages.intake
- python313Packages.slack-bolt
- sonota
- python313Packages.mkdocs-drawio-exporter

The 7 failures are caused by jupyter-server, which this PR also addresses.
