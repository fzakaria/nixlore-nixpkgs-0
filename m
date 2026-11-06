From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Fri, 06 Nov 2026 14:55:23 +0000
Message-ID: <582477.rc4493764367@nixpkgs.nixlore.dev>
In-Reply-To: <582477.rc4493449800@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev> <582477.rc4493449800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477#discussion_r4493764367
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-paperless-exporter/package.nix b/pkgs/by-name/pr/prometheus-paperless-exporter/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  vendorHash = "sha256-tcDvjvh8ZwxRfTD8/rZwNanIxqN7UMFd2p6F3Yid4iM=";
> +
> +  __structuredAttrs = true;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

I dropped `-w` but kept `-s`. fixupPhase strips with `-S`, which removes debug info but keeps the symbol table, so without `-s` the installed binary grows from 12.8 MB to 14.3 MB on aarch64-darwin (a stripped linux/amd64 build grows by the same 1.5 MB). Go already implies `-w` with `-s`, so the binary is the same size as before.
