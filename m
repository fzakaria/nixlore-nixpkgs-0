From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Mon, 28 Jul 2025 21:31:47 +0000
Message-ID: <426636.c3129943224@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3129943224
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably some file-system related thing. For the dependency it happens for in renovate (`fast-xml-parser`), I could mitigate it happening in several ways.

I could reproduce it by having:
```
patchShebangs node_modules/.pnpm/fast-xml-parser@4.4.1 node_modules/.pnpm/node_modules/fast-xml-parser
```

But doing just `patchShebangs node_modules/.pnpm/fast-xml-parser@4.4.1` or `patchShebangs node_modules/.pnpm/node_modules/fast-xml-parser` works.

Also if we remove the line:
```
find -name 'node_modules' -type d -exec rm -rf {} \; || true
```
between `pnpm build` and `pnpm install --offline --prod --ignore-scripts` it works. One weird thing though is if I leave it in, it says:
```
renovate> find: './node_modules': No such file or directory
```
So it shouldn't matter.

```
〉fd --list-details --hidden fast-xml result/lib/node_modules
lrwxrwxrwx 9 root root   56 Jan  1  1970 result/lib/node_modules/renovate/node_modules/.pnpm/@aws-sdk+core@3.840.0/node_modules/fast-xml-parser -> ../../fast-xml-parser@4.4.1/node_modules/fast-xml-parser
dr-xr-xr-x 3 root root 4.0K Jan  1  1970 result/lib/node_modules/renovate/node_modules/.pnpm/fast-xml-parser@4.4.1
dr-xr-xr-x 3 root root 4.0K Jan  1  1970 result/lib/node_modules/renovate/node_modules/.pnpm/fast-xml-parser@4.4.1/node_modules/fast-xml-parser
lrwxrwxrwx 9 root root   53 Jan  1  1970 result/lib/node_modules/renovate/node_modules/.pnpm/node_modules/fast-xml-parser -> ../fast-xml-parser@4.4.1/node_modules/fast-xml-parser
```

These two paths are pointing to the same file while one being symlink, I think this plays into the issue as well.

Also I notice a patching in the end anyways:
```
renovate> patching script interpreter paths in /nix/store/7yhah44addyd2wkg919mknjjkhgxybdn-renovate-41.21.3
```

So do we even need to patch things in the pnpm hook? I guess it is useful if some build command or similar relies on the patched binaries. But in the final artifact it will be patched by another hook.
