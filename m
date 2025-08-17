From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 570.181 -> 580.76.05
Date: Sun, 17 Aug 2025 18:32:41 +0000
Message-ID: <433366.c3194573801@nixpkgs.nixlore.dev>
In-Reply-To: <433366@nixpkgs.nixlore.dev>
References: <433366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433366#issuecomment-3194573801
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick workaround for crashing GTK apps (everything GNOME freezing when doing anything, etc.) is to add `GSK_RENDERER=ngl` to your environment _temporarily_.
 
Something like this:
```nix
environment.sessionVariables = {
  # Workaround for NVIDIA 580.76.05 drivers freezing Wayland Vulkan GTK apps on close.
  # Remove with next driver update.
  # https://github.com/NixOS/nixpkgs/pull/433366
  # > This issue has been root caused and fix will be available in next released driver.
  # > The fix will be in the next 580 release, it just missed the cutoff for 580.76.05.
  # https://forums.developer.nvidia.com/t/580-release-feedback-discussion/341205/111
  GSK_RENDERER = "ngl";
};
```
