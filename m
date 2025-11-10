From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_androidenv.emulateApp:_default_argument_values_cause_?= =?utf-8?q?=E2=80=9CError:_Package_path_is_not_valid._Valid_system_image_p?= =?utf-8?q?aths_are:_null=E2=80=9D?=
Date: Mon, 10 Nov 2025 21:10:50 +0000
Message-ID: <460128.c3513909167@nixpkgs.nixlore.dev>
In-Reply-To: <460128@nixpkgs.nixlore.dev>
References: <460128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460128#issuecomment-3513909167
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be more clear:
I'm on `x86_64-linux`.
So I set `abiVersion = "x86_64";` and it runs because a) the architecture is supported to be run directly on my system and b) it's an architecture that has a corresponding system image.

Ultimately you'd have to check the https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/repo.json **(which is mentioned in the androidenv docs)** and see what's available.

For example:

```
$ cat pkgs/development/mobile/androidenv/repo.json | jq '.images."35".default | keys'
[
  "arm64-v8a",
  "x86_64"
]
```

~~Alternatively you can check the repl and see what images are available under `androidPkgs.system-images`~~ (EDIT: this doesn't appear to be comprehensive, I'd stick to the json.)

It's a duplicate of #187853 because **the cause and resolution are the same** - they didn't check the file and specified an abi version that isn't supported.
