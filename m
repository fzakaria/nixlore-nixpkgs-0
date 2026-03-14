From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus: promtool will not be built
Date: Sat, 14 Mar 2026 18:22:02 +0000
Message-ID: <499813.c4061031914@nixpkgs.nixlore.dev>
In-Reply-To: <499813@nixpkgs.nixlore.dev>
References: <499813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499813#issuecomment-4061031914
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is being built but it is an extra output that you need to configure to persist. You can check here to learn more about packages with multiple outputs, and how to get the "cli" output which will give you access to `promtool`: https://ryantm.github.io/nixpkgs/stdenv/multiple-output/

tl;dr:
```nix
environment.systemPackages = [
  prometheus
  prometheus.cli
];
```

Maybe one of the maintainers could comment on why this is not packaged by default.

```
$ nix log /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0
...
Running phase: installPhase
Moving /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0/bin/promtool to /nix/store/9wz2rwlg8lzf8c8p6hr7srxd8whc7p2f-prometheus-3.10.0-cli/bin/promtool
Running phase: fixupPhase
Moving /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0/share/doc to /nix/store/rsis0z6jsrx9n0fvcgaa2y1wm56il43a-prometheus-3.10.0-doc/share/doc
Removing empty /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0/share/ and (possibly) its parents
shrinking RPATHs of ELF executables and libraries in /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0
shrinking /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0/bin/prometheus
shrinking /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0/bin/migrate
checking for references to /build/ in /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0...
patching script interpreter paths in /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0
stripping (with command strip and flags -S -p) in  /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/rsis0z6jsrx9n0fvcgaa2y1wm56il43a-prometheus-3.10.0-doc
checking for references to /build/ in /nix/store/rsis0z6jsrx9n0fvcgaa2y1wm56il43a-prometheus-3.10.0-doc...
patching script interpreter paths in /nix/store/rsis0z6jsrx9n0fvcgaa2y1wm56il43a-prometheus-3.10.0-doc
shrinking RPATHs of ELF executables and libraries in /nix/store/9wz2rwlg8lzf8c8p6hr7srxd8whc7p2f-prometheus-3.10.0-cli
shrinking /nix/store/9wz2rwlg8lzf8c8p6hr7srxd8whc7p2f-prometheus-3.10.0-cli/bin/promtool
checking for references to /build/ in /nix/store/9wz2rwlg8lzf8c8p6hr7srxd8whc7p2f-prometheus-3.10.0-cli...
patching script interpreter paths in /nix/store/9wz2rwlg8lzf8c8p6hr7srxd8whc7p2f-prometheus-3.10.0-cli
stripping (with command strip and flags -S -p) in  /nix/store/9wz2rwlg8lzf8c8p6hr7srxd8whc7p2f-prometheus-3.10.0-cli/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 3.10.0 in the output of the command /nix/store/8mdcgy6239v55cv5qdrgn14lhy2hm3ms-prometheus-3.10.0/bin/prometheus --version
prometheus, version 3.10.0 (branch: unknown, revision: unknown)
  build user:       nix@nixpkgs
  build date:       unknown
  go version:       go1.25.7
  platform:         linux/amd64
  tags:             builtinassets
Finished versionCheckPhase
```
