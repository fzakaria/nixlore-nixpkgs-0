From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stremio-linux-shell: needs mpv to run
Date: Sun, 10 May 2026 17:06:56 +0000
Message-ID: <518706.c4415853094@nixpkgs.nixlore.dev>
In-Reply-To: <518706@nixpkgs.nixlore.dev>
References: <518706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518706#issuecomment-4415853094
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you reliably reproduce this issue? I encountered it a few times in the past but I was never able to reproduce it on a second run.

Also, what makes you think that mpv is missing? From what I can tell, mpv is what prints "Non-C locale detected. This is not supported". mpv is also in `buildInputs` and in the runtime closure of stremio-linux-shell. Why would it have to be in `$PATH`?

https://github.com/NixOS/nixpkgs/blob/7c97f84bab4623cf994dd7dca2c3c195fcb9bab0/pkgs/by-name/st/stremio-linux-shell/package.nix#L86

My best guess is that stremio-linux-shell's `Player` and `Tray` are racing to read/write the current locale. I'm currently building with the following patch, which has resolved that issue for me:
```diff
diff --git a/src/main.rs b/src/main.rs
index 3ce3af2..f1c365f 100644
--- a/src/main.rs
+++ b/src/main.rs
@@ -74,9 +74,9 @@ fn main() -> ExitCode {
         server.start(args.dev).expect("Failed to start server");
     }

+    let mut player = Player::new();
     let tray = Tray::new(config.tray);
     let mut app = App::new();
-    let mut player = Player::new();

     let mut event_loop = EventLoop::<UserEvent>::with_user_event()
         .build()
```
But I'm not sure about the correctness of this patch and I haven't upstreamed it because there has been a major (unreleased) architectural change on `main`.
