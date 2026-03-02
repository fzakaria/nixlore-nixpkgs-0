From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: only build GLX on darwin when targetting x11
Date: Mon, 02 Mar 2026 21:26:52 +0000
Message-ID: <495951.c3987005459@nixpkgs.nixlore.dev>
In-Reply-To: <495951@nixpkgs.nixlore.dev>
References: <495951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495951#issuecomment-3987005459
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitting them into separate outputs works as well as having separate callPackage instances (i.e., `kosmickrisp` with `eglPlatforms = [ "macos" ];`, and `libGLX` with `vulkanDrivers = [ ]; vulkanLayers = [ ];`). The main motivation to disable GLX for kosmickrisp is to not unnecessarily pull in any X11 dependencies that would otherwise be rarely needed on darwin.

The outputs themselves for GL and Vulkan are entirely disjunct.
