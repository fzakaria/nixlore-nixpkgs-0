From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc.libbpf-tools: init at 0.37.0
Date: Sat, 10 Oct 2026 02:43:03 +0000
Message-ID: <488231.rc4236085721@nixpkgs.nixlore.dev>
In-Reply-To: <488231.rc4177112340@nixpkgs.nixlore.dev>
References: <488231@nixpkgs.nixlore.dev> <488231.rc4177112340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488231#discussion_r4236085721
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
> @@ -32,6 +38,53 @@ python3Packages.buildPythonApplication rec {
> [...]
> +
> +    hardeningDisable = [ "all" ];
> +
> +    makeFlags = [
> +      "prefix=${placeholder "out"}"
> +      "USE_BLAZESYM=1"
> +      "BPFTOOL=${lib.getExe' bpftools "bpftool"}"
> +      "INCLUDES=-I$(OUTPUT) -I${libbpf}/include/uapi -I${libbpf}/include"

My memory is a bit fuzzy, and I tried several different approaches to consolidating the changes, so this line might be a leftover from an earlier attempt.
