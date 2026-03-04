From: "kubkon" <kubkon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Wed, 04 Mar 2026 20:30:59 +0000
Message-ID: <478907.rc2885943326@nixpkgs.nixlore.dev>
In-Reply-To: <478907.patch.6a6b02f3c1bf@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev> <478907.patch.6a6b02f3c1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#discussion_r2885943326
X-GitHub-Login: kubkon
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

I have recently fast-forwarded Zed's dependency on `livekit/rust-sdks` and have included your changes from this PR in Zed proper (the commit: https://github.com/zed-industries/zed/pull/50352/changes/641ef1fa8ac1c05054cd2974fee6b755334896e7). FWIW I have made you a co-author @jrobsonchase. Anyhow, what we, NixOS users as Zed, have recently noticed is that linking `libwebrtc` as an SO with `-fvisibility=default` and `rtc_use_pipewire = true` causes the resultant `libwebrtc.so` to export pipewire symbols that you would normally expect in `libpipewire.so`:

```
$ ~/d/zed @0d215f250e• ❱ nm -D /nix/store/3wnqb79nwzh5gk7wkvx9l1sns8i9c5g5-livekit-libwebrtc-137-unstable-2025-11-24-dev/lib/libwebrtc.so 2>/dev/null | grep -i "pw_\|pipewire" | head -20
00000000007cec20 W pw_context_connect
00000000007cec30 W pw_context_connect_fd
00000000007cec00 W pw_context_destroy
00000000007cec10 W pw_context_new
00000000007cea50 W pw_core_disconnect
00000000007cea90 W pw_get_library_version
00000000007cea80 W pw_init
00000000007cea60 W pw_loop_destroy
00000000007cea70 W pw_loop_new
00000000007ceaa0 W pw_properties_new_string
00000000007cec40 W pw_proxy_destroy
00000000007ceab0 W pw_stream_add_listener
00000000007ceac0 W pw_stream_connect
00000000007ceae0 W pw_stream_dequeue_buffer
00000000007ceaf0 W pw_stream_destroy
00000000007cead0 W pw_stream_disconnect
00000000007ceb40 W pw_stream_get_node_id
00000000007ceb50 W pw_stream_get_state
00000000007ceb00 W pw_stream_new
00000000007ceb10 W pw_stream_queue_buffer
```

This in turns causes a null pointer dereference when `rodio/cpal` is trying to initialize a default audio device (input or output) since the loader seems to use `libwebrtc.so` exported pipewire stubs as pipewire symbols when `dlopen`ing pipewire ALSA plugin. Given that these are not yet resolved in `libwebrtc.so` - correct me if I'm wrong here but it seems that webrtc patches as the pointers in said stubs when we first request pipewire usage *in* libwebrtc - we deref address of 0x0 and crash.

My best take on this so far is to surgically hide the problematic symbols via a version script, but perhaps there's a better way? Looking forward to your thoughts on this!
