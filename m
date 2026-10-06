From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbuspp,openvpn3: fix build with C++20
Date: Tue, 06 Oct 2026 01:07:33 +0000
Message-ID: <569341.rc4190526090@nixpkgs.nixlore.dev>
In-Reply-To: <569341.patch.9be9bf4874bb@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev> <569341.patch.9be9bf4874bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341#discussion_r4190526090
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdbuspp/package.nix b/pkgs/by-name/gd/gdbuspp/package.nix
> @@ -19,6 +19,20 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-LwEUNBQ7BUyoTm8tBgE4hwL7AbimCY/grQus8lWSI/M=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      # Require C++20 for abseil-cpp 202608.
> +      url = "https://github.com/OpenVPN/gdbuspp/commit/7462325fb03d318658eaa9fecfc34f46cc5705fc.patch";

```suggestion
      url = "https://github.com/OpenVPN/gdbuspp/commit/7462325fb03d318658eaa9fecfc34f46cc5705fc.patch?full_index=1";
```
a problem unique to fetchpatch2 (compared to fetchpatch) is that the embedded commit hashes can cause instability in the context of the text we download. thus, we need to ask github to give us the full commit hash (which is stable) using `?full_index=1`. the same applies to the other patches in this pr. you'll need to regenerate hashes after fixing this.

(understandable mistake: the whole fetchpatch 1 vs. 2 distinction is confusing, and they each have their own unique issues. hopefully one day we'll have a new version which solves the problems of both…)
