From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: add man output
Date: Tue, 11 Nov 2025 20:16:44 +0000
Message-ID: <460510.rc2515632627@nixpkgs.nixlore.dev>
In-Reply-To: <460510.patch.20384a7f4e36@nixpkgs.nixlore.dev>
References: <460510@nixpkgs.nixlore.dev> <460510.patch.20384a7f4e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460510#discussion_r2515632627
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
> @@ -21,8 +21,10 @@ stdenvNoCC.mkDerivation {
>  
>    installPhase = ''
>      runHook preInstall
> -    mkdir -p "$out"
> -    lndir "${timeshift-unwrapped}" "$out"
> +  '' + lib.concatMapStrings (outputName: ''
> +    mkdir -p "''$${outputName}"
> +    lndir "${timeshift-unwrapped}" "''$${outputName}"

Sorry for the loose ends.
This suggestion is tested locally.

```suggestion
    lndir "${timeshift-unwrapped.${outputName}}" "''$${outputName}"
```
