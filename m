From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 01 Aug 2026 22:06:03 +0000
Message-ID: <548235.rc3696763049@nixpkgs.nixlore.dev>
In-Reply-To: <548235.patch.da86323a0594@nixpkgs.nixlore.dev>
References: <548235@nixpkgs.nixlore.dev> <548235.patch.da86323a0594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548235#discussion_r3696763049
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slack-term/package.nix b/pkgs/by-name/sl/slack-term/package.nix
> @@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
>    version = "0.5.0";
>  
>    src = fetchFromGitHub {
> -    owner = "erroneousboat";
> +    owner = "jpbruinsslot";
>      repo = "slack-term";
>      rev = "v${finalAttrs.version}";

https://github.com/jpbruinsslot/slack-term/archive/v0.5.0.tar.gz
reports "multiple possibilities"

- https://github.com/jpbruinsslot/slack-term/releases/tag/v0.5.0

```
this path will be fetched (281.3 KiB download, 2.1 MiB unpacked):
  /nix/store/ix0pmhxxilqcjsjf1jgafhm83dqk3npl-source
copying path '/nix/store/ix0pmhxxilqcjsjf1jgafhm83dqk3npl-source' from 'https://cache.nixos.org'...
checking outputs of '/nix/store/b2xii9wm5fx3r7lwaimnx5pgpzi8xsdb-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/jpbruinsslot/slack-term/archive/v0.5.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source> 100    105 100    105   0      0    398      0                              0
source> unpacking source archive /build/download.tar.gz
source> tar: This does not look like a tar archive
source> 
source> gzip: stdin: not in gzip format
source> tar: Child returned status 1
source> tar: Error is not recoverable: exiting now
source> do not know how to unpack source archive /build/download.tar.gz
error: Cannot build '/nix/store/b2xii9wm5fx3r7lwaimnx5pgpzi8xsdb-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ix0pmhxxilqcjsjf1jgafhm83dqk3npl-source
       Last 13 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/jpbruinsslot/slack-term/archive/v0.5.0.tar.gz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       > 100    105 100    105   0      0    398      0                              0
       > unpacking source archive /build/download.tar.gz
       > tar: This does not look like a tar archive
       >
       > gzip: stdin: not in gzip format
       > tar: Child returned status 1
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /build/download.tar.gz
       For full logs, run:
         nix log /nix/store/b2xii9wm5fx3r7lwaimnx5pgpzi8xsdb-source.drv
slack-term: failed
```

might be this?

```suggestion
    tag = "v${finalAttrs.version}";
```
