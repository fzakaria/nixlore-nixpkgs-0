From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 3.1.6 -> 4.0.3
Date: Sun, 15 Feb 2026 12:41:56 +0000
Message-ID: <490401.c3904386600@nixpkgs.nixlore.dev>
In-Reply-To: <490401@nixpkgs.nixlore.dev>
References: <490401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490401#issuecomment-3904386600
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bumping the version! Were you able to get bear to run? On NixOS I made a simple hello world program+makefile, ran bear, and I get this error:


```
> ./result/bin/bear -- make
ERROR: ld.so: object '/usr/local/libexec/bear/$LIB/libexec.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
g++ -o hello hello.cpp
// many more repeates of the `ERROR: ld.so: ... line`
```

And the compile_commands.json is empty.

I think it has to do with that warning, which seems to come from the crate's build.rs. I stuck claude on it, and  it suggested:

```
  postPatch = ''
    substituteInPlace bear/build.rs \
      --replace-fail 'const DEFAULT_WRAPPER_PATH: &str = "/usr/local/libexec/bear";' \
        "const DEFAULT_WRAPPER_PATH: &str = \"$out/libexec/bear\";" \
      --replace-fail 'const DEFAULT_PRELOAD_PATH: &str = "/usr/local/libexec/bear/$LIB";' \
        "const DEFAULT_PRELOAD_PATH: &str = \"$out/lib\";"
  '';
```

which when added seems to work. My compile_commands.json is now non-empty, and the errors are gone.  I guess conceptually this makes sense to me: we're installing to $out, not to /usr like on a normal FHS. WDYT?
