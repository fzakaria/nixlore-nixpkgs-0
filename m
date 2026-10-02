From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemc: default SC_CPLUSPLUS to C++17 in installed headers
Date: Fri, 02 Oct 2026 17:07:08 +0000
Message-ID: <569106.rc4167998716@nixpkgs.nixlore.dev>
In-Reply-To: <569106.patch.1e48bc82157a@nixpkgs.nixlore.dev>
References: <569106@nixpkgs.nixlore.dev> <569106.patch.1e48bc82157a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569106#discussion_r4167998716
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemc/package.nix b/pkgs/by-name/sy/systemc/package.nix
> @@ -16,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-v/PcQu0m/7zyx2TtpZrLFbHtknahgVCkzcRi3lgrRGw=";
>    };
>  
> +  # consumers must see the SC_CPLUSPLUS the library was built with, otherwise it follows their own -std and fails to link
> +  postPatch = ''
> +    substituteInPlace src/sysc/kernel/sc_cmnhdr.h \
> +      --replace-fail '#  define SC_CPLUSPLUS SC_CPLUSPLUS_AUTO_' '#  define SC_CPLUSPLUS 201703L'

(nonblocking nit) it would be nice if we could keep overriding the edition (even past stuff that SystemC explicitly supports) trivial, but the derivation is so simple it doesn't really matter. if i think of anything good, i'll send a follow-up PR.
