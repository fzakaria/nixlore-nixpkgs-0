From: "KitsuneDev" <KitsuneDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Wed, 29 Apr 2026 02:34:12 +0000
Message-ID: <503456.rc3158290894@nixpkgs.nixlore.dev>
In-Reply-To: <503456.rc3142565477@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.rc3142565477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3158290894
X-GitHub-Login: KitsuneDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +        "implementation_version": "1",
> +        "description": "A Vulkan layer that patches SteamVR's vrcompositor to address issues for wired headsets (Vive, Index, Beyond, PSVR2, etc).",
> +        "disable_environment": {
> +          "DISABLE_STEAMVR_LINUX_FIXES": "1"
> +        }
> +      }
> +    }
> +    EOF

That would work - I _personally_ like having this inlined/the way it is because it is easier to control and adapt. All the `VkLayer_steamvr_linux_fixes.json` file really does is tell Vulkan to load the library anyway. I know it increases the maintenance burden _slightly_, but I don't mind maintaining it separately as it makes it easier to debug the VR stack.
