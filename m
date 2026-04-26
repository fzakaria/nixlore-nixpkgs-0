From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] hmcl: add libxkbcommon and jdk 25, don't use system glfw by default
Date: Sun, 26 Apr 2026 05:19:46 +0000
Message-ID: <513593.rc3143022441@nixpkgs.nixlore.dev>
In-Reply-To: <513593.patch.bce8fdcf53ed@nixpkgs.nixlore.dev>
References: <513593@nixpkgs.nixlore.dev> <513593.patch.bce8fdcf53ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513593#discussion_r3143022441
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -206,6 +207,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      Starting with Minecraft 26.1, Wayland support can be enabled
> +      by adding the JDK arguments -DMC_DEBUG_ENABLED and
> +      -DMC_DEBUG_PREFER_WAYLAND. If needed, configure them in
> +      HMCL -> Advanced Settings -> JVM Options -> JVM Arguments.
> +
> +      Users who are still on an older version and want to use Wayland should
> +      enable HMCL -> Advanced Settings -> Workaround -> Use System GLFW.
> +      Otherwise, keep it disabled.

“Users who are still on an older version” is ambiguous here (older Minecraft? older HMCL?). Consider spelling out the version boundary explicitly (e.g. “Minecraft < 26.1”) so users don’t accidentally enable “Use System GLFW” on versions where it’s known to crash.
```suggestion
      Users running Minecraft versions earlier than 26.1 who want to use
      Wayland should enable HMCL -> Advanced Settings -> Workaround ->
      Use System GLFW. Otherwise, keep it disabled.
```
