From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 27 Jul 2026 23:07:37 +0000
Message-ID: <544060.rc3661540325@nixpkgs.nixlore.dev>
In-Reply-To: <544060.rc3654355108@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.rc3654355108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3661540325
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimega/package.nix b/pkgs/by-name/mi/minimega/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  makeWrapper,
> +  libpcap,
> +  libnl,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "minimega";
> +  version = "3.0.1";
> +  rev = "1fe073faa4eceb6056de1bc400fd782c0e40c164";

The `rev` is needed to fill in the version metadata in `version.go`

```bash
    var (
      Version  = \"${finalAttrs.version}\"
      Revision = \"${finalAttrs.rev}\"
      Date     = \"$(date -d @$SOURCE_DATE_EPOCH --rfc-3339=date)\"
    )" > internal/version/version.go
```
