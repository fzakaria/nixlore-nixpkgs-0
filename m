From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Thu, 27 Aug 2026 11:45:52 +0000
Message-ID: <548099.c5438495563@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5438495563
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing. It's already wrapped by the gtk wrapper, so we can just append there.

I have no experience how Vulkan works, so I read the nixpkgs discord package and https://github.com/KhronosGroup/Vulkan-Loader/blob/main/docs/LoaderInterfaceArchitecture.md 

The package for discord uses VK_ADD_DRIVER_FILES, and I think it's more appropriate.
VK_ICD_FILENAMES appears to be deprecated and may be removed in a future Vulkan Loader. 
Further, it and its successor VK_DRIVER_FILES seem to force the loader to use certain json files, so there is no way to override them. 
@v3rm1n0 It would be great if you could retest it now, as I only have an AMD gpu :)

Also do you have provide more detailed reproduction instructions for the unmute bug? It never happened for me.
