From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksa: init at 2026.5.7.4397
Date: Fri, 20 Feb 2026 07:53:03 +0000
Message-ID: <492242.rc2831884285@nixpkgs.nixlore.dev>
In-Reply-To: <492242.patch.670a36178e0a@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev> <492242.patch.670a36178e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242#discussion_r2831884285
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksa/package.nix b/pkgs/by-name/ks/ksa/package.nix

I needed to add this in my private package to make it work in Hyprland but I know nothing about Vulkan, Wayland or anything even remotely related so take that with grain of salt. I just know it started working for me, after I added this:

```suggestion
      --unset WAYLAND_DISPLAY \
      --unset WAYLAND_SOCKET \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
      --prefix VK_LAYER_PATH : "${vulkan-validation-layers}/share/vulkan/explicit_layer.d" \
```
