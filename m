From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `http://` -> `https://` reverts
Date: Thu, 05 Mar 2026 13:30:16 +0000
Message-ID: <496887.rc2890017676@nixpkgs.nixlore.dev>
In-Reply-To: <496887@nixpkgs.nixlore.dev>
References: <496887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496887#discussion_r2890017676
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/getopt/package.nix b/pkgs/by-name/ge/getopt/package.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "getopt";
>    version = "1.1.6";
>    src = fetchurl {
> -    url = "https://frodo.looijaard.name/system/files/software/getopt/getopt-${finalAttrs.version}.tar.gz";
> +    url = "http://frodo.looijaard.name/system/files/software/getopt/getopt-${finalAttrs.version}.tar.gz";

```
[$] curl http://frodo.looijaard.name/system/files/software/getopt/getopt-1.1.6.tar.gz
<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN">
<html><head>
<title>302 Found</title>
</head><body>
<h1>Found</h1>
<p>The document has moved <a href="https://frodo.looijaard.name/system/files/software/getopt/getopt-1.1.6.tar.gz">here</a>.</p>
<hr>
<address>Apache/2.4.59 (Debian) Server at frodo.looijaard.name Port 80</address>
</body></html>
```
curl on https seems to hang for me
