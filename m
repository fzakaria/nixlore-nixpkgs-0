From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Mon, 01 Jun 2026 11:03:14 +0000
Message-ID: <521460.rc3333601074@nixpkgs.nixlore.dev>
In-Reply-To: <521460.r4400591693@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.r4400591693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3333601074
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  };
> +
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = "${finalAttrs.src}/yarn.lock";
> +    hash = "sha256-OvVhxOn3hqWuqaK62fFdbSe3MZhQe4PXllihaLqNOyc=`";
> +  };
> +
> +  electronZip = fetchurl {

You do not need to download this specific Electron revision, this will also mask the EOL status of this version. Please use the `electron_38` package, it should look something like:

```nix
{ ..., electron_38 }: {
  [ ... ]
  
  // omit electronZip
  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";

  buildInputs = [...] ++ electron_38.buildInputs;

  postPatch = ''
   mkdir -p build/electron-unpacked

   unzip ${electron_38.src} -d build/electron-unpacked
   [...]
  '';

   
  meta = { 
    [...]
    inherit (electron_38.meta) platforms;
  };
```

I'm presuming that `ELECTRON_SKIP_BINARY_DOWNLOAD` is required and the `electron_38` package output is not enough to serve as `.electronDist`. Adjusting the build this way worked for me locally and let me start greenlight, you will however now be required to allow the insecure electron package explicitly as electron 38 is EOL.
