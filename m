From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Fri, 12 Dec 2025 10:19:03 +0000
Message-ID: <469950.rc2613689763@nixpkgs.nixlore.dev>
In-Reply-To: <469950.rc2613522485@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.rc2613522485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2613689763
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix

Initially I tried it with just `$out`, but when I was creating the tarball, I had to remove the pnpm store files from the final output, so we can only place only the tarball there (and `.fetcher-version`). The pnpm store files were in  `$out/v10` and I got a permission denied error when I tried to move them to a new temp directory.
I don't completely understand why, because I saw other file deletions from `$out` previously.

You can try it at https://github.com/gepbird/nixpkgs/commit/cb623466ff7886ebb829473fcd3a7cfce8f20ec3 by running `nix build -f . bash-language-server.pnpmDeps --rebuild -L`, you will get many of these logs:
```console
       > mv: cannot remove '/nix/store/36gvq344dib14zra5fasqbyskqfmr5fh-bash-language-server-pnpm-deps/v10/index/fa/5eab34de5f607361659cb8d515ec629b428c0d88826ab8106ee4640605408d-string-length@4.0.2.json': Permission denied
       > mv: cannot remove '/nix/store/36gvq344dib14zra5fasqbyskqfmr5fh-bash-language-server-pnpm-deps/v10/index/fb/7369c10127468201b71e1fca16e54033e0248d07d48108917ed284b5233c60-jest-pnp-resolver@1.2.3.json': Permission denied
       > mv: cannot remove '/nix/store/36gvq344dib14zra5fasqbyskqfmr5fh-bash-language-server-pnpm-deps/v10/index/fc/e68a2b4c58aecdc39b1458a8bff20dcf85c455156210e55cc8519afdf3f75e-to-fast-properties@2.0.0.json': Permission denied
       > mv: cannot remove '/nix/store/36gvq344dib14zra5fasqbyskqfmr5fh-bash-language-server-pnpm-deps/v10/index/fd/2aefe1db30c903417e8846a73f68e986f71b3dd2ad40ea047e6b4ee84647b6-concat-map@0.0.1.json': Permission denied
       > mv: cannot remove '/nix/store/36gvq344dib14zra5fasqbyskqfmr5fh-bash-language-server-pnpm-deps/v10/index/fe/b15e0a934941b852663195c0ef51155df13ea6e71114bc326210cc2b43ff39-commander@13.1.0.json': Permission denied
```
