From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Fri, 13 Nov 2026 14:44:47 +0000
Message-ID: <579213.rc4564678476@nixpkgs.nixlore.dev>
In-Reply-To: <579213.r5892948238@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev> <579213.r5892948238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#discussion_r4564678476
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -104,326 +107,381 @@ let
> [...]
> +      if [ -e "$out/libexec/virtualbox/VBoxVolInfo" ]; then
> +        patchelf --add-rpath "${lib.makeLibraryPath [ lvm2 ]}" "$out/libexec/virtualbox/VBoxRT.so"
> +      fi
> +
> +      # VBoxDxVk loads Vulkan dynamically; add its path after RPATH shrinking.
> +      if [ -e "$out/libexec/virtualbox/VBoxDxVk.so" ]; then
> +        patchelf --add-rpath "${lib.makeLibraryPath [ vulkan-loader ]}" \
> +          "$out/libexec/virtualbox/VBoxDxVk.so"

I observed that most other `dlopen`'ed libraries have their absolute paths patched in here. I honestly like your `patchelf` approach more, as it is probably more robust against changes in the virtualbox source code. I still want to mention it here: Maybe there is a disadvantage that I'm not aware of.
