From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Wed, 06 May 2026 00:12:18 +0000
Message-ID: <508784.c4384139581@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4384139581
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some debugging and digging through the docs, it looks like we should be using `<timestamp>id_` in the URL.
If you open `https://web.archive.org/web/20251210212517/https://app.netdata.cloud/agent.tar.gz` in browser, you'll see an Internet Archive's toolbar, meaning it's not the original content. Likely, changes to the UI or response headers lead to different hashes.

With `id_` in the link, it's supposed to return the originally preserved content.

I didn't manage to find it in written form anywhere on the Internet Archive itself, but it's in the [docs of the openwaybackmachine](https://github.com/internetarchive/wayback/blob/a331f968c2a8b3ef56b82dc3a9faed11900e84b2/src/site/xdoc/administrator_manual.xml#L342-L343), and in the docs of the [Python 3 web archiving toolkit](https://github.com/webrecorder/pywb/blob/main/docs/manual/rewriter.rst#url-rewrite-type-modifier), and on the [Wiki help page for the Wayback Machine](https://en.wikipedia.org/wiki/Help:Using_the_Wayback_Machine#Specific_archive_copy)

Where it also says
> `if_` or `fw_` Iframe - return document formatted normally, but without the navigational toolbar.

So, with `https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz` it leads straight to the download.

Here's what I'm getting with nix-prefetch-url:
```shell
❯ nix hash convert --hash-algo sha256 --to sri $(nix-prefetch-url "https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz") 
path is '/nix/store/jcvp183xz742aiwl4jprjagx9lxkjwwq-agent.tar.gz'
sha256-cRsy0Pw5UWkFy3IlSNsyQbmpJBTgIj9zDBuj1nReHEM=

```
