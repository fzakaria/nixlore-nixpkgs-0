From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zed-editor: 0.204.5 -> 0.207.4
Date: Thu, 25 Sep 2025 15:08:15 +0000
Message-ID: <445924.c3334648753@nixpkgs.nixlore.dev>
In-Reply-To: <445924@nixpkgs.nixlore.dev>
References: <445924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445924#issuecomment-3334648753
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce it.

My guess is that for some reason, on your system, `candle-book/Cargo.toml` comes before `Cargo.toml` in the result of the glob.
(Note: `candle-book` is not a dependency, of the package, but is a sibling in the git repo of the dependency)

The relevant lines:

https://github.com/NixOS/nixpkgs/blob/7e0bcb51b14269ba0963182c8666aa3cb645568e/pkgs/build-support/rust/fetch-cargo-vendor-util.py#L169-L194

Ideally, the top-most `Cargo.toml` file gets found in the glob, but my *guess* is that it found the `candle-book/Cargo.toml` file first, which is currently broken (since it cannot find the workspace root needed for workspace inheritance, because candle-book is not listed in the top level Cargo.toml as a workspace member.

So, you could either edit the git repos's top Cargo.toml to include candle-book, or just straight up delete the `candle-book` subdir in the `postBuild` of the `fetchCargoVendor` FOD.

---

In any case how would we avoid this issue in the future?
Having error handling could be good: just start reading the next Cargo.toml if the current one threw an error.

@niklaskorz could you test if you can in any way reproduce this failure on your system or CI.
And if yes, please edit `fetch-cargo-vendor-util.py` to log the results of the `glob` function.
(If you only build `zed-editor.cargoDeps` you will only have to rebuild a few packages e.g cargo itself, so it wont take ages to debug)
