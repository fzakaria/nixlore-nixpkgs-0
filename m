From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Wed, 01 Oct 2025 08:07:31 +0000
Message-ID: <445583.rc2393781711@nixpkgs.nixlore.dev>
In-Reply-To: <445583.rc2393110450@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.rc2393110450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2393781711
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ringboard.nix b/nixos/modules/services/misc/ringboard.nix
> @@ -0,0 +1,79 @@
> [...]
> +      serviceConfig = {
> +        Type = "exec";
> +        ExecStart = "${cfg.waylandPackage}/bin/ringboard-wayland";
> +        Restart = "on-failure";
> +        Slice = "session-ringboard.slice";
> +      };
> +      environment.RUST_LOG = "trace";
> +    };

I enabled both services, and it seems to work just fine:

```
 systemctl status --user ringboard-x11
● ringboard-x11.service - Ringboard clipboard listener (X11)
     Loaded: loaded (/etc/systemd/user/ringboard-x11.service; enabled; preset: ignored)
     Active: active (running) since Wed 2025-10-01 10:02:58 CEST; 1min 14s ago
 Invocation: 3d124a082f2e40ae90e9476d4ea5af87
       Docs: https://github.com/SUPERCILEX/clipboard-history
   Main PID: 2857 (ringboard-x11)
      Tasks: 1 (limit: 38026)
     Memory: 1.6M (peak: 3.5M)
        CPU: 20ms
     CGroup: /user.slice/user-1001.slice/user@1001.service/session.slice/session-ringboard.slice/ringboard-x11.service
             └─2857 /nix/store/h0c1m2mjhhbbwkdkdibzgjahbc2cs78z-ringboard-0.12.2-unstable-2025-09-23/bin/ringboard-x11

Oct 01 10:02:58 nixframe systemd[2721]: Starting Ringboard clipboard listener (X11)...
Oct 01 10:02:58 nixframe systemd[2721]: Started Ringboard clipboard listener (X11).
Oct 01 10:02:58 nixframe ringboard-x11[2857]: [INFO  ringboard_x11] Starting Ringboard X11 clipboard listener v0.12.2.
Oct 01 10:02:58 nixframe ringboard-x11[2857]: [INFO  ringboard_x11] Using configuration V1 { auto_paste: false, fast_path_optimizations: true }
Oct 01 10:02:58 nixframe ringboard-x11[2857]: [INFO  clipboard_history_watcher_utils::deduplication] Loading the previous 11 entries in Favorites ring for duplicate detection.
Oct 01 10:02:58 nixframe ringboard-x11[2857]: [INFO  clipboard_history_watcher_utils::deduplication] Loading the previous 2048 entries in Main ring for duplicate detection.
Oct 01 10:02:58 nixframe ringboard-x11[2857]: [INFO  ringboard_x11] Starting event loop.

❯ systemctl status --user ringboard-wayland
× ringboard-wayland.service - Ringboard clipboard listener (Wayland)
     Loaded: loaded (/etc/systemd/user/ringboard-wayland.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2025-10-01 10:03:00 CEST; 1min 21s ago
   Duration: 1ms
 Invocation: 33786947afaf473a8c82cd1487c88cf8
       Docs: https://github.com/SUPERCILEX/clipboard-history
    Process: 3303 ExecStart=/nix/store/l6cvx686dg966xn5as4ra2z4s757n5aq-ringboard-wayland-0.12.2-unstable-2025-09-23/bin/ringboard-wayland (code=exited, status=1/FAILURE)
   Main PID: 3303 (code=exited, status=1/FAILURE)

Oct 01 10:02:59 nixframe systemd[2721]: ringboard-wayland.service: Failed with result 'exit-code'.
Oct 01 10:03:00 nixframe systemd[2721]: ringboard-wayland.service: Scheduled restart job, restart counter is at 5.
Oct 01 10:03:00 nixframe systemd[2721]: ringboard-wayland.service: Start request repeated too quickly.
Oct 01 10:03:00 nixframe systemd[2721]: ringboard-wayland.service: Failed with result 'exit-code'.
Oct 01 10:03:00 nixframe systemd[2721]: Failed to start Ringboard clipboard listener (Wayland).
```
