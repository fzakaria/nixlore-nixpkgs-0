From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: switch to wrapped by default
Date: Sun, 14 Dec 2025 08:51:20 +0000
Message-ID: <461050.c3650495445@nixpkgs.nixlore.dev>
In-Reply-To: <461050@nixpkgs.nixlore.dev>
References: <461050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461050#issuecomment-3650495445
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims it broke `evcxr` in a468b2ed92390d5bc7044101cb57cf5b13b98c86. Before it worked:

```
$ echo 42 | nix run -f. evcxr
Welcome to evcxr. For help, type :help
42
```

Now it fails as:

```
$ echo 42 | nix run -f. evcxr
Welcome to evcxr. For help, type :help
Error: Compilation failed, but no parsable errors were found. STDERR:
mold: fatal: unknown command line option: -run

STDOUT:

```
