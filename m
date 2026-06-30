From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: add xtensa + esp
Date: Tue, 30 Jun 2026 20:13:02 +0000
Message-ID: <537158.rc3501570734@nixpkgs.nixlore.dev>
In-Reply-To: <537158.rc3501416482@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev> <537158.rc3501416482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158#discussion_r3501570734
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -856,8 +863,16 @@ rec {
>            secondComponent = elemAt l 1;
>            thirdComponent = elemAt l 2;
>          in
> +        # cpu-vendor-abi
> +        if secondComponent == "esp" then

This approach is the simplest… maybe branch prediction is smart
