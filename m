From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpy-utils: drop fusepy, modernize derivation and unbreak on darwin
Date: Mon, 08 Jun 2026 00:08:01 +0000
Message-ID: <522549.rc3370321411@nixpkgs.nixlore.dev>
In-Reply-To: <522549.patch.cd63cf95627c@nixpkgs.nixlore.dev>
References: <522549@nixpkgs.nixlore.dev> <522549.patch.cd63cf95627c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522549#discussion_r3370321411
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpy-utils/package.nix b/pkgs/by-name/mp/mpy-utils/package.nix
> @@ -1,30 +1,47 @@
> [...]
>  
> -  propagatedBuildInputs = with python3Packages; [
> -    fusepy
> +  patches = [
> +    # https://github.com/nickzoic/mpy-utils/pull/20
> +    (fetchpatch2 {
> +      name = "use-mfusepy.patch";
> +      url = "https://github.com/aciceri/mpy-utils/commit/1513b4dc1096bd8861792cd13abafd2342fb5510.patch?full_index=1";

```suggestion
      url = "https://github.com/nickzoic/mpy-utils/commit/1513b4dc1096bd8861792cd13abafd2342fb5510.patch?full_index=1";
```
