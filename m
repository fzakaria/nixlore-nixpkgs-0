From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_12: fix CVE-2026-145650
Date: Thu, 10 Dec 2026 10:40:45 +0000
Message-ID: <600266.rc4871002680@nixpkgs.nixlore.dev>
In-Reply-To: <600266.patch.55fc26ea8bcf@nixpkgs.nixlore.dev>
References: <600266@nixpkgs.nixlore.dev> <600266.patch.55fc26ea8bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600266#discussion_r4871002680
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210104045.wwHb7VAKfnVaAF20Ht6KsRxRPE9paS0Gu1raO8a3Erg@z>

> diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
> @@ -56,6 +57,18 @@ let
>        version = "12.9.0";
>        srcHash = "sha256-lcs9nh9GIKfy5QYabUCj/pIpePAjLeeKBlu4UKm8zgM=";
>        cargoHash = "sha256-Kyow1HuClzc8qBh1GUUaboOB28ut321hUNVSzctyKEE=";
> +      patches = [
> +        (fetchpatch {
> +          name = "CVE-2026-145650.patch";
> +          url = "https://github.com/pnpm/pnpm/commit/6bfdae0fbb280b0774e1e8a2cf75932692e81cf8.patch";

To avoid changes to the patch, we should add `full_index=1`

```suggestion
          url = "https://github.com/pnpm/pnpm/commit/6bfdae0fbb280b0774e1e8a2cf75932692e81cf8.patch?full_index=1";
```
