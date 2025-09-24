From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.3
Date: Wed, 24 Sep 2025 23:03:09 +0000
Message-ID: <443247.c3330968920@nixpkgs.nixlore.dev>
In-Reply-To: <443247@nixpkgs.nixlore.dev>
References: <443247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443247#issuecomment-3330968920
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a [semi-workaround](https://github.com/espanso/espanso/issues/2444#issuecomment-3330957539) for the official download, but it is not working (and gives an odd error) from this PR.

The error changes if one copies `./result/Applications/Espanso.app` to `/Applications` and tries to run from there.

```
$ open result/Applications/Espanso.app --args launch
The application cannot be opened for an unexpected reason, error=Error Domain=RBSRequestErrorDomain Code=5 "Launch failed." UserInfo={NSLocalizedFailureReason=Launch failed., NSUnderlyingError=0xbc501c8d0 {Error Domain=NSPOSIXErrorDomain Code=162 "Unknown error: 162" UserInfo={NSLocalizedDescription=Launchd job spawn failed}}}
$ cp -a result/Applications/Espanso.app /Applications
$ open /Applications/Espanso.app
_LSOpenURLsWithCompletionHandler() failed with error -10810.
```

Seems like these are often codesigning errors, but attempting to force codesign also fails (I presume because the `espanso` binary is actually a symlink / immutable in the nix store)

```
$ codesign --deep --force -s- /Applications/Espanso.app
/Applications/Espanso.app: replacing existing signature
/Applications/Espanso.app: internal error in Code Signing subsystem
In subcomponent: /Applications/Espanso.app/Contents/MacOS/espanso
```

Nope, it's not a symlink.

Making writable and re-codesigning gives the same error.

```
$ stat /Applications/Espanso.app/Contents/MacOS/espanso
  File: /Applications/Espanso.app/Contents/MacOS/espanso
  Size: 15851504        Blocks: 30960      IO Block: 4096   regular file
Device: 1,17    Inode: 114466486   Links: 1
Access: (0755/-rwxr-xr-x)  Uid: (  501/n8henrie)   Gid: (   80/   admin)
Access: 2025-09-24 17:02:15.573154158 -0600
Modify: 1969-12-31 17:00:01.000000000 -0700
Change: 2025-09-24 17:02:09.262992566 -0600
 Birth: 1969-12-31 17:00:01.000000000 -0700
```
