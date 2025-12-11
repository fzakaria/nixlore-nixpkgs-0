From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mautrix-discord: refactor
Date: Thu, 11 Dec 2025 05:20:47 +0000
Message-ID: <469813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469813
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fixing the registration bug I determined that the module was way too verbose and did not need to provide all of the options provided in the application. I've stopped explicitly declaring all options that aren't needed to make a basic version of the module function. The assertions have also been updated to mirror this fact and will alert a user when the specific required options are unset. A new documentation file was also added as this module, like other mautrix modules, is quite complex and may need more explaining. I have also made a lot of option descriptions more concise

I am also on the fence about adding this default declaration in the config:
```nix
services.mautrix-discord.settings = {
	homeserver = lib.mkDefault {
	  software = "standard";
	  status_endpoint = null;
	  message_send_checkpoint_endpoint = null;
	  async_media = false;
	  websocket = false;
	  ping_interval_seconds = 0;
	};
	
	appservice = lib.mkDefault {
	  hostname = "0.0.0.0";
	  database = {
	    type = "sqlite3";
	    uri = "file:${cfg.dataDir}/mautrix-discord.db?_txlock=immediate";
	    max_open_conns = 20;
	    max_idle_conns = 2;
	    max_conn_idle_time = null;
	    max_conn_lifetime = null;
	  };
	  id = "discord";
	  bot = {
	    username = "discordbot";
	    displayname = "Discord bridge bot";
	    avatar = "mxc://maunium.net/nIdEykemnwdisvHbpxflpDlC";
	  };
	  ephemeral_events = true;
	  async_transactions = false;
	  as_token = default_token;
	  hs_token = default_token;
	};
	
	bridge = lib.mkDefault {
	  username_template = "discord_{{.}}";
	  displayname_template = "{{if .Webhook}}Webhook{{else}}{{or .GlobalName .Username}}{{if .Bot}} (bot){{end}}{{end}}";
	  channel_name_template = "{{if or (eq .Type 3) (eq .Type 4)}}{{.Name}}{{else}}#{{.Name}}{{end}}";
	  guild_name_template = "{{.Name}}";
	  private_chat_portal_meta = "default";
	  public_address = null;
	  avatar_proxy_key = "generate";
	  portal_message_buffer = 128;
	  startup_private_channel_create_limit = 5;
	  delivery_receipts = false;
	  message_status_events = false;
	  message_error_notices = true;
	  restricted_rooms = true;
	  autojoin_thread_on_open = true;
	  embed_fields_as_tables = true;
	  mute_channels_on_create = false;
	  sync_direct_chat_list = false;
	  resend_bridge_info = false;
	  custom_emoji_reactions = true;
	  delete_portal_on_channel_delete = false;
	  delete_guild_on_leave = true;
	  federate_rooms = true;
	  prefix_webhook_messages = true;
	  enable_webhook_avatars = false;
	  use_discord_cdn_upload = true;
	  cache_media = "unencrypted";
	
	  direct_media = {
	    enabled = false;
	    allow_proxy = true;
	    server_key = "generate";
	  };
	
	  animated_sticker = {
	    target = "webp";
	    args = {
	      width = 320;
	      height = 320;
	      fps = 25;
	    };
	  };
	
	  double_puppet_server_map = { };
	  double_puppet_allow_discovery = false;
	  login_shared_secret_map = { };
	
	  command_prefix = "!discord";
	
	  management_room_text = {
	    welcome = "Hello, I'm a Discord bridge bot.";
	    welcome_connected = "Use `help` for help.";
	    welcome_unconnected = "Use `help` for help or `login` to log in.";
	    additional_help = "";
	  };
	
	  backfill = {
	    forward_limits = {
	      initial = {
	        dm = 0;
	        channel = 0;
	        thread = 0;
	      };
	      missed = {
	        dm = 0;
	        channel = 0;
	        thread = 0;
	      };
	      max_guild_members = -1;
	    };
	  };
	
	  encryption = {
	    allow = false;
	    default = false;
	    appservice = false;
	    msc4190 = false;
	    require = false;
	    allow_key_sharing = false;
	    plaintext_mentions = false;
	
	    delete_keys = {
	      delete_outbound_on_ack = false;
	      dont_store_outbound = false;
	      ratchet_on_decrypt = false;
	      delete_fully_used_on_decrypt = false;
	      delete_prev_on_new_session = false;
	      delete_on_device_delete = false;
	      periodically_delete_expired = false;
	      delete_outdated_inbound = false;
	    };
	
	    verification_levels = {
	      receive = "unverified";
	      send = "unverified";
	      share = "cross-signed-tofu";
	    };
	
	    rotation = {
	      enable_custom = false;
	      milliseconds = 604800000;
	      messages = 100;
	      disable_device_change_key_rotation = false;
	    };
	  };
	
	  provisioning = {
	    prefix = "/_matrix/provision";
	    shared_secret = "generate";
	    debug_endpoints = false;
	  };
	
	  permissions = {
	    "*" = "relay";
	  };
	};
	
	logging = lib.mkDefault {
	  min_level = "info";
	  writers = [{
	    type = "stdout";
	    format = "pretty-colored";
	    time_format = " ";
	  }];
	};
};
```
It's basically just the example config that is generated by default on normal linux systems, however it does bloat the file quite a bit. The upside to having the entire config be generated like this is if a user were to go double check the configuration file that nixos made they may see some defaults for the application they may want to change. This config would just ensure that every option in the program is set. But again, very torn on actually including it.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469813
base-commit: 6f5627061fe63c3cb19c1b30951b23b6eedd4c52
