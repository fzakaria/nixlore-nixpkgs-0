From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Sat, 31 Oct 2026 19:46:50 +0000
Message-ID: <576696.rc4433069339@nixpkgs.nixlore.dev>
In-Reply-To: <576696.patch.227466fc6331@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev> <576696.patch.227466fc6331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#discussion_r4433069339
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix

Since bazelbuild/bazel#31148 the server jar is compressed, so this command misses some of Bazel's runtime dependencies, need to uncompress it too to find all dependencies:

```sh
    {
      find "$INSTALL_BASE" -type f -exec \
        ${gnugrep}/bin/grep --text --only-matching --no-filename "$NIX_STORE/[^/]*" '{}' \;
      unzip -p "$INSTALL_BASE/A-server.jar" | ${gnugrep}/bin/grep --text --only-matching "$NIX_STORE/[^/]*"
    } | sort -u >> $out/nix-support/depends
```
