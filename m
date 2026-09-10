From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Thu, 10 Sep 2026 22:31:47 +0000
Message-ID: <560589.c5626317965@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5626317965
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by adding

`export GIO_EXTRA_MODULES="${glib-networking}/lib/gio/modules:$GIO_EXTRA_MODULES"`

to `profile`

This is what I got with the debug variables upon going on the Model Hub page :

```
(process:99585): GLib-GIO-DEBUG: 00:20:09.586: GSocketClient: Starting new address enumeration
(process:99585): GLib-GIO-DEBUG: 00:20:09.586: GSocketClient: Address enumeration succeeded
(process:99585): GLib-GIO-DEBUG: 00:20:09.586: g_socket_client_enumerator_callback: starting connection attempt 0x569245315d20 for GSocketClientAsyncConnectData 0x56924530faa0
(process:99585): GLib-GIO-DEBUG: 00:20:09.586: GSocketClient: Starting TCP connection attempt
(process:99585): GLib-GIO-DEBUG: 00:20:09.586: GSocketClient: Connection attempt failed: Network is unreachable
(process:99585): GLib-GIO-DEBUG: 00:20:09.586: GSocketClient: Starting new address enumeration
(process:99585): GLib-GIO-DEBUG: 00:20:09.586: GSocketClient: Address enumeration succeeded
(process:99585): GLib-GIO-DEBUG: 00:20:09.586: g_socket_client_enumerator_callback: starting connection attempt 0x5692453069d0 for GSocketClientAsyncConnectData 0x56924530faa0
(process:99585): GLib-GIO-DEBUG: 00:20:09.586: GSocketClient: Starting TCP connection attempt
(process:99585): libsoup-DEBUG: 00:20:09.588: [SESSION QUEUE] [0x56924530b880] [CONNECTING] Processing item, paused=0 state=1
(process:99585): libsoup-DEBUG: 00:20:09.588: [SESSION QUEUE] [0x5692452fdda0] [STARTING] Processing item, paused=0 state=0
(process:99585): GLib-GIO-DEBUG: 00:20:09.634: GSocketClient: TCP connection successful
(process:99585): GLib-GIO-DEBUG: 00:20:09.634: GSocketClient: Starting application layer connection
(process:99585): GLib-GIO-DEBUG: 00:20:09.634: GSocketClient: Connection successful!
(process:99585): libsoup-DEBUG: 00:20:09.634: [SESSION QUEUE] [0x56924530b880] [READY] Processing item, paused=0 state=4
(process:99585): libsoup-DEBUG: 00:20:09.634: [SESSION QUEUE] [0x56924530b880] [FINISHING] Processing item, paused=0 state=9
(process:99585): libsoup-DEBUG: 00:20:09.635: [SESSION QUEUE] [0x5692452fdda0] [STARTING] Processing item, paused=0 state=0
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: g_socket_client_connect_async: starting new g_socket_client_connect_async() with GTask 0x56924531f820 and GSocketClientAsyncConnectData 0x56924530c460
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: GSocketClient: Starting new address enumeration
(process:99585): libsoup-DEBUG: 00:20:09.635: [SESSION QUEUE] [0x5692452fdda0] [CONNECTING] Processing item, paused=0 state=1
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: GSocketClient: Address enumeration succeeded
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: g_socket_client_enumerator_callback: starting connection attempt 0x56924531cf20 for GSocketClientAsyncConnectData 0x56924530c460
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: GSocketClient: Starting TCP connection attempt
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: GSocketClient: Connection attempt failed: Network is unreachable
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: GSocketClient: Starting new address enumeration
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: GSocketClient: Address enumeration succeeded
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: g_socket_client_enumerator_callback: starting connection attempt 0x56924531cf20 for GSocketClientAsyncConnectData 0x56924530c460
(process:99585): GLib-GIO-DEBUG: 00:20:09.635: GSocketClient: Starting TCP connection attempt
(process:99585): GLib-GIO-DEBUG: 00:20:09.637: GSocketClient: Connection failed: Operation was cancelled
```
