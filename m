From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: No EGL / GL configurations available across GPU terminals (Kitty, Ghostty, Alacritty) on Intel Broadwell
Date: Tue, 06 Oct 2026 11:38:38 +0000
Message-ID: <557626.c6015436724@nixpkgs.nixlore.dev>
In-Reply-To: <557626@nixpkgs.nixlore.dev>
References: <557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557626#issuecomment-6015436724
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also happens on my AMD iGPUs.

This broke the upstream vicinae flake.
Also i can no longer play minecraft.

This only broke recently (~30th of September) for me.

**Edit**: It is worth noting that the affected version of Minecraft is 1.20.1 with NeoForge (haven't tested vanilla), which is before their switch to Vulkan, version 26.3 (vanilla, after the switch to Vulkan) works fine.

Vicinae doesn't work with the upstream flake regardless of whether EGL or Vulkan is forced in QT.
Pinning the vicinae flakes nixpkgs to my version isn't an option, as it doesn't link on latest (probably part of the issue).

The nixpkgs version of Vicinae works fine.

**Edit 2**: Vanilla Minecraft 1.20.1 seems to work just fine. Additionally creating a new NeoForge 1.20.1 instance also works. No mod is loaded before the failure.

I create and start my Minecraft instances via Prism Launcher. I use GraalVM (as provided by `graalvmPackage.graalvm-oracle_17`), OpenJDK 17 (provided via `jdk17`) works fine for the broken instance.
