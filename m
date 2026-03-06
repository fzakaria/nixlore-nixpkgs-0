From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Fri, 06 Mar 2026 17:24:11 +0000
Message-ID: <478907.rc2896960289@nixpkgs.nixlore.dev>
In-Reply-To: <478907.rc2885943326@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev> <478907.rc2885943326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#discussion_r2896960289
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/0001-shared-libraries.patch b/pkgs/by-name/li/livekit-libwebrtc/0001-shared-libraries.patch
> @@ -1,15 +1,13 @@
> [...]
> +@@ -143,8 +143,8 @@
>   # target_defaults and direct_dependent_settings.
>   config("common_inherited_config") {
> -   defines = []
> +   defines = [ "PROTOBUF_ENABLE_DEBUG_LOGGING_MAY_LEAK_PII=0" ]
>  -  cflags = []
>  -  ldflags = []
>  +  cflags = [ "-fvisibility=default" ]

If you look at the next line in that patch, it's also adding additional linker args for some other shared libraries that it depends on.  I wonder if those libraries were in a similar situation, and adding pipewire there might be a better approach?

Mostly a shot in the dark here - I wasn't involved with the original build of this in nixpkgs. @niklaskorz  or @WeetHet would probably have a better idea.

For now though, I'll go ahead and pull in your version script!
