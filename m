From: "goloroden" <goloroden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Sat, 17 Jan 2026 07:30:17 +0000
Message-ID: <473262.rc2700725368@nixpkgs.nixlore.dev>
In-Reply-To: <473262.rc2696771810@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.rc2696771810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2700725368
X-GitHub-Login: goloroden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "eventsourcingdb";
> +  version = "1.2.0";
> +
> +  src =
> +    let
> +      srcs = {
> +        x86_64-linux = fetchurl {
> +          url = "https://web.archive.org/web/20251223112723/https://eventsourcingdb.s3.fr-par.scw.cloud/eventsourcingdb-linux-amd64";

We now provide all versions ever released as versioned download links 🥳
Generally speaking, the download link looks like this:

`https://eventsourcingdb.s3.fr-par.scw.cloud/<version>/eventsourcingdb-<os>-<arch>[.exe]`

where

- `version` can be one of `1.2.0`, `1.1.0`, `1.0.3`, `1.0.2`, `1.0.1`, and `1.0.0`,
- `os` can be one of `darwin`, `linux`, and `windows`,
- and `arch` can be one of `amd64` and `arm64`.

In case of Windows, the suffix `.exe` needs to be specified, for macOS and Linux, it must not.

So, e.g., if you want to download version 1.1.0 for Windows on ARM64, the link would be: https://eventsourcingdb.s3.fr-par.scw.cloud/1.1.0/eventsourcingdb-windows-arm64.exe

Any combination of `version`, `os`, and `arch` works.

I hope this helps move things forward. If you need anything else, please let me know.
