From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Mon, 17 Nov 2025 15:54:59 +0000
Message-ID: <461064.c3542606579@nixpkgs.nixlore.dev>
In-Reply-To: <461064@nixpkgs.nixlore.dev>
References: <461064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461064#issuecomment-3542606579
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this solves the segfault is that our tensorflow ships with tensorflow 6.32.1 statically linked.

```
❯ nix-shell -p python3.pkgs.tensorflow --run "python3 -c 'import google.protobuf; print(google.protobuf.__version__)'"
fetching path input 'path:/nix/store/g489k232fczc77km8m7wsdd97wxqdyd9-source'
6.32.1
```
