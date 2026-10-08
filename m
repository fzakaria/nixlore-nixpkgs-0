From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arf: init at 0.6.0
Date: Thu, 08 Oct 2026 20:13:22 +0000
Message-ID: <507808.c6068203498@nixpkgs.nixlore.dev>
In-Reply-To: <507808@nixpkgs.nixlore.dev>
References: <507808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507808#issuecomment-6068203498
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build fails on darwin with or without sandbox

```
 {
   lib,
+  stdenv,
   rustPlatform,
@@
   checkFlags = [
     "--skip=history::history_menu_selection_replaces_existing_buffer"
     "--skip=external::formatter::tests::formatter_process_receives_stdin_and_expected_arguments"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # These TUI tests time out on Darwin with sandboxing enabled.
+    # The restart test also times out with sandboxing disabled.
+    "--skip=history::replacing_error_option_leaves_history_status_unavailable"
+    "--skip=restart::restart_preserves_environment_and_reconnects_ipc"
   ];

```
