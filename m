From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk: init module
Date: Mon, 07 Dec 2026 01:36:28 +0000
Message-ID: <598289.rc4819996826@nixpkgs.nixlore.dev>
In-Reply-To: <598289.rc4818097982@nixpkgs.nixlore.dev>
References: <598289@nixpkgs.nixlore.dev> <598289.rc4818097982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598289#discussion_r4819996826
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rustdesk.nix b/nixos/modules/programs/rustdesk.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    hardware.uinput.enable = lib.mkIf cfg.uinput.enable true;
> +
> +    environment.sessionVariables = lib.mkIf cfg.gstreamer.enable {
> +      GST_PLUGIN_SYSTEM_PATH_1_0 = lib.mkDefault gstreamerPluginPath;

Good catch — it would have. GST_PLUGIN_SYSTEM_PATH_1_0 replaces the default path: gstregistry.c only falls back to the compiled-in path and ~/.local/share/gstreamer-1.0/plugins when the variable is unset, so every other app in the session would lose its plugins. Switched to GST_PLUGIN_PATH, which is scanned in addition to the system paths.
The session variable is only needed because the root --service re-executes the real binary through run_as_user instead of going through the wrapper, so the wrapper's own GStreamer paths never reach the per-user server.
