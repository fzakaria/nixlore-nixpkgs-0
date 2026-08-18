From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-rss-feed: tell the difference with the full package
Date: Tue, 18 Aug 2026 13:31:29 +0000
Message-ID: <553380.rc3804509644@nixpkgs.nixlore.dev>
In-Reply-To: <553380.rc3799553174@nixpkgs.nixlore.dev>
References: <553380@nixpkgs.nixlore.dev> <553380.rc3799553174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553380#discussion_r3804509644
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-rss-feed-full/package.nix b/pkgs/by-name/md/mdbook-rss-feed-full/package.nix
> @@ -0,0 +1,9 @@
> +{
> +  mdbook-rss-feed,
> +  ...

So actually I just understood how the curl expression works:

```nix
{
  curlMinimal,
  ...
}@args:

curlMinimal.override (
  {
    brotliSupport = true;
    http3Support = true;
    idnSupport = true;
    pslSupport = true;
    zstdSupport = true;
  }
  // removeAttrs args [ "curlMinimal" ]
)
```

This passes most of `args` to `curlMinimal.override`. This makes `curl.override` work, because override arguments are passed into `args`!

Can you do that here as well?
