From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivliostyle: init at 11.1.0
Date: Wed, 22 Jul 2026 16:10:52 +0000
Message-ID: <544599.rc3631858690@nixpkgs.nixlore.dev>
In-Reply-To: <544599.patch.ec3b2759fa48@nixpkgs.nixlore.dev>
References: <544599@nixpkgs.nixlore.dev> <544599.patch.ec3b2759fa48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544599#discussion_r3631858690
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivliostyle/package.nix b/pkgs/by-name/vi/vivliostyle/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace src/browser.ts \
> +      --replace-fail \
> +        "executableBrowser = '/usr/bin/chromium';" \
> +        "executableBrowser = '${lib.getExe defaultBrowser}';"
> +  '';

I was able to scaffold a basic project using the tool, but it fails to build the book because it attempts to [download chrome](https://github.com/vivliostyle/vivliostyle-cli/blob/f4442dbde145d36e60c804a71c5ba913cd5a4bdb/src/browser.ts#L437-L452), which doesn't work under NixOS.

```shellSession
❯ ../../result/bin/vivliostyle-cli build book.html
INFO Installing theme files
INFO Launching PDF build environment
INFO Rendering browser is not installed yet. Downloading now.

Downloading chrome 150.0.7871.115 - 187.3 MB [====================] unpacking

ERROR Error: Failed to launch the browser process:  Code: 127

stderr:
/home/user/.cache/vivliostyle/browsers/chrome/linux-150.0.7871.115/chrome-linux64/chrome: error while loading shared libraries: libglib-2.0.so.0: cannot open shared object file: No such file or directory

TROUBLESHOOTING: https://pptr.dev/troubleshooting

    at ChildProcess.onClose (file:///nix/store/53l9k5n77r0mhjrkyxwrdybyjdpdlfzb-vivliostyle-cli-11.1.0/lib/node_modules/.pnpm/@puppeteer+browsers@3.0.4/node_modules/@puppeteer/browsers/lib/launch.js:339:24)
    at ChildProcess.emit (node:events:521:24)
    at ChildProcess._handle.onexit (node:internal/child_process:295:12)

If you think this is a bug, please report at https://github.com/vivliostyle/vivliostyle-cli/issues
```

Patching the browser like this should work, although I haven't tested it, yet.
