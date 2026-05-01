From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Fri, 01 May 2026 17:31:49 +0000
Message-ID: <514964.c4360669956@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4360669956
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you have tested this right?

Yeah, the zip issue is fixed for all the archives I tested.

```sh
# Current version
$ file --version
file-5.45
magic file from /nix/store/4qsjicbg5fjdm5bv0246phnhkw3c1ilk-file-5.45/share/misc/magic

$ cat example.zip | file -
/dev/stdin: Zip archive data, at least v1.0 to extract, compression method=store

# This PR
$ /nix/store/zw701n3lpn46hip4l74lyxm0i7xrapdy-file-5.47/bin/file --version
file-5.47
magic file from /nix/store/zw701n3lpn46hip4l74lyxm0i7xrapdy-file-5.47/share/misc/magic

$ cat example.zip | /nix/store/zw701n3lpn46hip4l74lyxm0i7xrapdy-file-5.47/bin/file -
/dev/stdin: Zip archive data, at least v1.0 to extract, compression method=store
```
