From: "matejcik" <matejcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uv: uv sync fails in docker when build backend is uv_build with a higher version
Date: Fri, 05 Sep 2025 08:52:01 +0000
Message-ID: <440101.c3257588472@nixpkgs.nixlore.dev>
In-Reply-To: <440101@nixpkgs.nixlore.dev>
References: <440101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440101#issuecomment-3257588472
X-GitHub-Login: matejcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so here's my result. in all cases using `uv_build>=0.8.14` for buildsystem

environment:

### (A) Alpine base image
* alpine Python 3.12.11
* upstream uv 0.8.6

✅ `uv sync` works

### (B) Nix installed into Alpine, `nix-shell -p uv`
* nix uv 0.8.6 (`/nix/store/hxvcjq4a053l4gm8asl4ynjyhlz2azib-uv-0.8.6/bin/uv`)
* alpine Python 3.12.11

✅ `uv sync` works

### (C) as above but `nix shell -p uv python312`
* nix uv 0.8.6 (`/nix/store/hxvcjq4a053l4gm8asl4ynjyhlz2azib-uv-0.8.6/bin/uv`)
* nix Python 3.12.11 (`/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12`)

❌ `uv sync` fails with "No such file or directory: uv-build"

### (A) Alpine shell with Nix Python present
* upstream uv 0.8.6
* nix Python 3.12.11 (`/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12`)  

❌ explicitly specified `uv sync --python=/nix/store/...` fails with: "No such file or directory: uv-build"

---

this indicates to me that the problem is **indeed not in the `uv` package** itself, because given the same conditions, upstream and nix version behaves the same

feel free to close the issue
still, i'd appreciate more hints as to where this issue is coming from. obviously, nix's python plays a role.
